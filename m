From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:06:08 +0000
Message-ID: <226218.rc1167432061@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167432061
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +# List of gui libraries to use. According to `./configure --help` ran on
> +# release 3.9.3, options are: (xlib|win32|fb|quartz|console|wayland|sdl2|beos)
> +, guiChoices ? [
> +  "xlib"
> +  "fb"
> +]
> +, xquartz # for the "quartz" --with-gui option
> +, libxkbcommon , wayland # for the "wayland" --with-gui option

```suggestion
, libxkbcommon
, wayland # for the "wayland" --with-gui option
```
