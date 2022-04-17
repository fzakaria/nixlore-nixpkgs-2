From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A bug in mutter is causing issues with window previews in some extensions
Date: Sun, 17 Apr 2022 03:26:02 +0000
Message-ID: <169002.c1100795180@nixpkgs.nixlore.dev>
In-Reply-To: <169002@nixpkgs.nixlore.dev>
References: <169002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169002#issuecomment-1100795180
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it bothers you enough, you can open a PR against mutter, adding the commits using `fetchpatch`:

https://github.com/NixOS/nixpkgs/blob/1ffba9f2f683063c2b14c9f4d12c55ad5f4ed887/pkgs/desktops/gnome/core/mutter/default.nix#L66 
https://github.com/NixOS/nixpkgs/blob/1ffba9f2f683063c2b14c9f4d12c55ad5f4ed887/pkgs/desktops/gnome/core/gnome-shell/default.nix#L96

Hopefully, the patch will apply without any changes.

Otherwise, you can wait for 42.1 release, for which tarballs should be available on Saturday, April 23:

https://wiki.gnome.org/FortyTwo
