From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: fix darwin-aarch64 build
Date: Thu, 12 Aug 2021 21:10:24 +0000
Message-ID: <133669.rc688087127@nixpkgs.nixlore.dev>
In-Reply-To: <133669.patch.d5d5bed95ed6@nixpkgs.nixlore.dev>
References: <133669@nixpkgs.nixlore.dev> <133669.patch.d5d5bed95ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133669#discussion_r688087127
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -2,7 +2,9 @@
>  , libgpgerror, libassuan, qtbase, wrapQtAppsHook
>  , ncurses, gtk2, gcr
>  , libcap ? null, libsecret ? null
> -, enabledFlavors ? [ "curses" "tty" "gtk2" "qt" "emacs" ] ++ lib.optionals stdenv.isLinux [ "gnome3" ]
> +, enabledFlavors ? [ "curses" "tty" "gtk2" "emacs" ]

```suggestion
, enabledFlavors ? [ "curses" "tty" "gtk2" "emacs" ]
```
you forgot a trailing whitespace
