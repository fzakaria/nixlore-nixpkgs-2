From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 16 Apr 2023 14:29:15 +0000
Message-ID: <226218.rc1167955004@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167432385@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167432385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167955004
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +  "mlcc"
> +  "mlterm-menu"
> +  "mlimgloader"
> +  "registobmp"
> +  "mlfc"
> +]
> +# Whether to enable the X window system
> +, enableX ? true

> Nit: I'd prefer Xorg or X11 rather than just 'X'.

Changed this to `withX11` to reflect upstream's inconsistent terminology.
