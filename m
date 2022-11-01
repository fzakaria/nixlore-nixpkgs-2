From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix cmake installation directories
Date: Tue, 01 Nov 2022 00:40:40 +0000
Message-ID: <197838.rc1009979032@nixpkgs.nixlore.dev>
In-Reply-To: <197838.rc1009794507@nixpkgs.nixlore.dev>
References: <197838@nixpkgs.nixlore.dev> <197838.rc1009794507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197838#discussion_r1009979032
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -154,6 +154,9 @@ stdenv.mkDerivation rec {
>      "-DHIP_COMMON_DIR=${hip}"
>      "-DROCCLR_PATH=${rocclr}"
>      "-DHIP_VERSION_BUILD_ID=0"
> +    "-DCMAKE_INSTALL_BINDIR=bin"

Done.
