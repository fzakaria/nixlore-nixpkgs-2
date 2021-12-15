From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde-frameworks: 5.87 -> 5.89
Date: Wed, 15 Dec 2021 17:37:10 +0000
Message-ID: <150669.rc769846956@nixpkgs.nixlore.dev>
In-Reply-To: <150669.rc769236571@nixpkgs.nixlore.dev>
References: <150669@nixpkgs.nixlore.dev> <150669.rc769236571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150669#discussion_r769846956
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kinit/default.nix b/pkgs/development/libraries/kde-frameworks/kinit/default.nix
> @@ -14,7 +14,6 @@ mkDerivation {
>      kconfig kcrash ki18n kio kservice kwindowsystem
>    ];
>    patches = [
> -    ./0001-kinit-libpath.patch

Some more background reading, linked from the commit you linked:

 - https://phabricator.kde.org/T12140

I see this must mean it's just not possible to do what this did. Discussion resolved then.
