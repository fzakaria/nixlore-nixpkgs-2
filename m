From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Mon, 30 Jan 2023 19:29:18 +0000
Message-ID: <167319.rc1091055657@nixpkgs.nixlore.dev>
In-Reply-To: <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r1091055657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -0,0 +1,204 @@
> [...]
> +            };
> +          };
> +
> +          scanPath = mkOption {
> +            description = mdDoc "A path which will be scanned for repositories.";
> +            type = types.nullOr types.path;
> +            default = null;
> +            example = "/srv/git";

```suggestion
            example = "/var/lib/git";
```
Nixos sues /var/lib for data
