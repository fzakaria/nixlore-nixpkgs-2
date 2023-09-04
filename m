From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 07:42:12 +0000
Message-ID: <253218.rc1314553720@nixpkgs.nixlore.dev>
In-Reply-To: <253218.r1608944308@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.r1608944308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1314553720
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper-tools.nix b/pkgs/games/prismlauncher/wrapper-tools.nix
> @@ -0,0 +1,65 @@
> +{ makeSetupHook, writeScript, writeText, runtimeShell }:
> +let
> +  hookScript = writeScript "wrapper-tools-setup-hook.in" ''
> +    #!@shell@

use `writeShellApplication` instead.
