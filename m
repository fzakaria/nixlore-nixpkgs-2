From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 06 Nov 2021 11:16:33 +0000
Message-ID: <141883.rc744113689@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r744113689
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -1,9 +1,15 @@
> [...]
> +, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
> +, qtshadertools
> +, openssl
> +, python3
> +}:
>  
>  qtModule {
>    pname = "qtdeclarative";

note: build is failing
build time is 2.5 hours on dual core
WIP splitBuildInstall
