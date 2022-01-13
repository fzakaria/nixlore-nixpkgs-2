From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: init at 1.1
Date: Thu, 13 Jan 2022 12:26:46 +0000
Message-ID: <154828.rc783911360@nixpkgs.nixlore.dev>
In-Reply-To: <154828.rc783727039@nixpkgs.nixlore.dev>
References: <154828@nixpkgs.nixlore.dev> <154828.rc783727039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154828#discussion_r783911360
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/syncterm/default.nix b/pkgs/applications/terminal-emulators/syncterm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  runtimeDependencies = [ ncurses SDL2 ]; # Both of these are dlopen()'ed at runtime...
> +  autoPatchelfIgnoreMissingDeps = true; # ...along with the nonexistent "ncursesw.so.6".
> +
> +  meta = with lib; {
> +    homepage = "https://syncterm.bbsdev.net/";
> +    description = "BBS terminal emulator";
> +    maintainers = with maintainers; [ embr ];
> +    license = licenses.gpl2;

:+1: Done!
