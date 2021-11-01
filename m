From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: bypass environment variables from ld.so
Date: Mon, 01 Nov 2021 22:29:58 +0000
Message-ID: <143842.rc740570896@nixpkgs.nixlore.dev>
In-Reply-To: <143842.patch.fa80fb5cf481@nixpkgs.nixlore.dev>
References: <143842@nixpkgs.nixlore.dev> <143842.patch.fa80fb5cf481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143842#discussion_r740570896
X-GitHub-Login: SuperSandro2000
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

Can you expand the comment to include a short sentence what this fixes?

Also please fetch https://invent.kde.org/plasma/kwin/-/commit/9a008b223ad696db3bf5692750f2b74e578e08b8.diff
