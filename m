From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Thu, 17 Feb 2022 12:09:44 +0000
Message-ID: <160343.rc808981130@nixpkgs.nixlore.dev>
In-Reply-To: <160343.patch.4be046c3cf06@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev> <160343.patch.4be046c3cf06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#discussion_r808981130
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgweather/default.nix b/pkgs/development/libraries/libgweather/default.nix
> @@ -22,13 +19,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libgweather";
> -  version = "40.0";
> +  version = "3.91.0";

Do we need to maintain both version? For example maybe evolution-data-server needs the old version? :thinking: 

- https://gitlab.gnome.org/GNOME/libgweather/-/commit/c4c161445d95c0a9e48b59f893988ef1f043e16a
- https://gitlab.gnome.org/GNOME/evolution-data-server/-/blob/3.43.2/CMakeLists.txt#L758
