From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sun, 30 Jan 2022 17:15:19 +0000
Message-ID: <141883.rc795216448@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r795216448
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28292,6 +28296,7 @@ with pkgs;
>    qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
>  
>    qimgv = libsForQt5.callPackage ../applications/graphics/qimgv { };
> +  qimgv-qt6 = libsForQt6.callPackage ../applications/graphics/qimgv { };

just for testing

todo: use qt6 for all packages that support it
