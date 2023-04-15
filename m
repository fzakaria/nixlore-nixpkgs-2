From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 14:00:40 +0000
Message-ID: <226218.rc1167550323@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167440197@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167440197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167550323
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +, gtk ? gtk3
> +# List of gui libraries to use. According to `./configure --help` ran on
> +# release 3.9.3, options are: (xlib|win32|fb|quartz|console|wayland|sdl2|beos)
> +, guiChoices ? [
> +  "xlib"
> +  "fb"
> +]
> +, xquartz # for the "quartz" --with-gui option

> What does xquartz have to do with native quartz windowing support?

That's probably one of my misunderstandings :)
