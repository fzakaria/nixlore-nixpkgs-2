From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 23 Oct 2024 08:03:54 +0000
Message-ID: <216245.rc1812127376@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1812127376
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    systemd.tmpfiles.settings."99-linux-enable-ir-emitter"."/var/lib/linux-enable-ir-emitter" = {
> +      d = {
> +        group = "root";
> +        mode = "0755";
> +        user = "root";
> +      };
> +    };

```suggestion
```
