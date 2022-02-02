From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:35:36 +0000
Message-ID: <141883.rc797612320@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797612320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
> @@ -0,0 +1,12 @@
> [...]
> +, qtdeclarative
> +, openssl
> +}:
> +
> +qtModule {
> +  pname = "qtquick3d";
> +  qtInputs = [ qtbase qtdeclarative ];
> +  buildInputs = [ openssl openssl.dev ];

openssl.out or openssl.bin? You are sure this works for cross compile? This looks weird.
