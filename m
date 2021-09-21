From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 21 Sep 2021 19:00:18 +0000
Message-ID: <138811.rc713336340@nixpkgs.nixlore.dev>
In-Reply-To: <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r713336340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/htop.nix b/nixos/modules/programs/htop.nix
> @@ -0,0 +1,58 @@
> [...]
> +      description = ''
> +        The htop package that should be used.
> +      '';
> +    };
> +
> +    enable = mkEnableOption "htop process monitor";
> +
> +    config = mkOption {

```
# Beware! This file is rewritten by htop when settings are changed in the interface.
# The parser is also very primitive, and not human-friendly.
```
