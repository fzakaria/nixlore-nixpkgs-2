From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 06:15:44 +0000
Message-ID: <113244.rc576571813@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.eb70b11e9751@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.eb70b11e9751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576571813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/hub.nix b/nixos/modules/services/misc/sourcehut/hub.nix
> @@ -0,0 +1,99 @@
> [...]
> +      default = "hubsrht";
> +      description = ''
> +        User for hub.sr.ht.
> +      '';
> +    };
> +
> +    port = mkOption {
> +      type = types.int;

```suggestion
      type = types.port;
```
