From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: bypass environment variables from ld.so
Date: Tue, 02 Nov 2021 21:28:01 +0000
Message-ID: <143842.rc741474487@nixpkgs.nixlore.dev>
In-Reply-To: <143842.rc740570896@nixpkgs.nixlore.dev>
References: <143842@nixpkgs.nixlore.dev> <143842.rc740570896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143842#discussion_r741474487
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -40,6 +40,8 @@ mkDerivation {
>      ./0002-xwayland.patch
>      ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
>      ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
> +    # https://github.com/NixOS/nixpkgs/issues/143272
> +    ./0004-wayland-pass-some-environment-variables-through-args.patch

https://invent.kde.org/plasma/kwin/-/merge_requests/1590.diff would be broken
but the commit diff wont be ( at least on github )
