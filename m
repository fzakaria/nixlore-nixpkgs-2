From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Mon, 19 Jun 2023 08:49:23 +0000
Message-ID: <237664.rc1233732372@nixpkgs.nixlore.dev>
In-Reply-To: <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev> <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#discussion_r1233732372
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, libxcb
> +
> +, withWayland ? false
> +, wayland
> +}:
> +let
> +  rlinkLibs = [
> +    gcc-unwrapped.libgcc

Eval is failing with missing attribute (because this is an alias?).
