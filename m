From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_systemd:_remove_patchelf,_coreutils_from_native?= =?utf-8?q?BuildInputs_as_it_is_p=E2=80=A6?=
Date: Mon, 26 Jul 2021 13:10:09 +0000
Message-ID: <131482.rc676588309@nixpkgs.nixlore.dev>
In-Reply-To: <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
References: <131482@nixpkgs.nixlore.dev> <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131482#discussion_r676588309
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -271,9 +270,7 @@ stdenv.mkDerivation rec {
>      gperf
>      ninja
>      meson
> -    coreutils # meson calls date, stat etc.
>      glibcLocales
> -    patchelf

Mind explaining why we don't need it anymore? Was its usage removed (when?) but this line left?
