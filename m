From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Sun, 19 Jul 2020 19:04:49 +0000
Message-ID: <93306.rc456943326@nixpkgs.nixlore.dev>
In-Reply-To: <93306.patch.7deb1c703291@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev> <93306.patch.7deb1c703291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#discussion_r456943326
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kdesu.nix b/pkgs/development/libraries/kde-frameworks/kdesu.nix
> @@ -11,4 +11,5 @@ mkDerivation {
>    buildInputs = [ kcoreaddons ki18n kpty kservice qtbase ];
>    propagatedBuildInputs = [ kpty ];
>    outputs = [ "out" "dev" ];
> +  patches = [ ./kdesu-search-for-wrapped-daemon-first.patch ];

Please move this file to `.../kde-frameworks/kdesu/default.nix` and update `kde-frameworks/default.nix`.
