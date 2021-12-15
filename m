From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde-frameworks: 5.87 -> 5.89
Date: Wed, 15 Dec 2021 13:33:44 +0000
Message-ID: <150669.rc769629123@nixpkgs.nixlore.dev>
In-Reply-To: <150669.rc769236571@nixpkgs.nixlore.dev>
References: <150669@nixpkgs.nixlore.dev> <150669.rc769236571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150669#discussion_r769629123
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kinit/default.nix b/pkgs/development/libraries/kde-frameworks/kinit/default.nix
> @@ -14,7 +14,6 @@ mkDerivation {
>      kconfig kcrash ki18n kio kservice kwindowsystem
>    ];
>    patches = [
> -    ./0001-kinit-libpath.patch

The commit that removed that part of the code doesn't seem to have added any replacement, that's why I removed the patch completely:
https://github.com/KDE/kinit/commit/be91fc21edcaaba1ac8fdb590febac7b32226174
