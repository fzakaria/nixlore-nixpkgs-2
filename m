From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add package option
Date: Thu, 27 Oct 2022 02:32:00 +0000
Message-ID: <197872.rc1006346926@nixpkgs.nixlore.dev>
In-Reply-To: <197872.patch.814a09a87a51@nixpkgs.nixlore.dev>
References: <197872@nixpkgs.nixlore.dev> <197872.patch.814a09a87a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197872#discussion_r1006346926
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -35,6 +35,15 @@ in
> [...]
>          description = lib.mdDoc "Group under which Sonaar runs.";
>        };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.sonarr;
> +        defaultText = literalExpression "pkgs.sonarr";
> +        description = ''

```suggestion
        description = lib.mdDoc ''
```
