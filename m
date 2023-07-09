From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:45:33 +0000
Message-ID: <224881.rc1257504114@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257504114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,344 @@
> [...]
> +
> +
> +    stateDirectory = mkOption {
> +      type = types.path;
> +      default = "/etc/pihole";
> +      internal = true;
> +      description = ''Path for any pihole state files.
> +      pihole does not support any path other than /etc/pihole.'';

```suggestion
      description = ''
        Path for any pihole state files.
        pihole does not support any path other than /etc/pihole.
      '';
```
Why is then even an setting? We could just hardcode it
