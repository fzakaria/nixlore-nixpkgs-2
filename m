From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 10:45:56 +0000
Message-ID: <169296.rc878839158@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r878839158
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,222 @@
> [...]
> +
> +  setupHook = ../hooks/qtbase-setup-hook.sh;
> +
> +  meta = with lib; {
> +    homepage = "https://www.qt.io/";
> +    description = "A cross-platform application framework for C++";
> +    license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
> +    maintainers = with maintainers; [ qknight ttuegel periklis bkchr milahu nickcao ];

We probably shouldn't add a people here that are barely active around here, anymore.
