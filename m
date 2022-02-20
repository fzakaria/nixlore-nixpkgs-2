From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_libxml2:_2.9.12_=E2=86=92_2.9.13?=
Date: Sun, 20 Feb 2022 14:45:46 +0000
Message-ID: <161071.rc810636646@nixpkgs.nixlore.dev>
In-Reply-To: <161071.patch.cb8aaea8fd5f@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev> <161071.patch.cb8aaea8fd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071#discussion_r810636646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -28,34 +43,33 @@ stdenv.mkDerivation rec {
>      #   https://github.com/NixOS/nixpkgs/pull/63174
>      #   https://github.com/NixOS/nixpkgs/pull/72342
>      ./utf8-xmlErrorFuncHandler.patch

This patch might [potentially](https://gitlab.gnome.org/GNOME/libxml2/-/commit/85b1792e37b131e7a51af98a37f92472e8de5f3f) not be needed any more. But we should probably focus on getting the security fixes in first.
