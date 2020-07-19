From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Sun, 19 Jul 2020 19:47:07 +0000
Message-ID: <93306.rc456947682@nixpkgs.nixlore.dev>
In-Reply-To: <93306.rc456943326@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev> <93306.rc456943326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#discussion_r456947682
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kdesu.nix b/pkgs/development/libraries/kde-frameworks/kdesu.nix
> @@ -11,4 +11,5 @@ mkDerivation {
>    buildInputs = [ kcoreaddons ki18n kpty kservice qtbase ];
>    propagatedBuildInputs = [ kpty ];
>    outputs = [ "out" "dev" ];
> +  patches = [ ./kdesu-search-for-wrapped-daemon-first.patch ];

Done.
