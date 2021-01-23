From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptopp: 8.2.0 -> 8.4.0
Date: Sat, 23 Jan 2021 12:24:49 +0000
Message-ID: <110555.rc563146645@nixpkgs.nixlore.dev>
In-Reply-To: <110555.patch.eefdd0983997@nixpkgs.nixlore.dev>
References: <110555@nixpkgs.nixlore.dev> <110555.patch.eefdd0983997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110555#discussion_r563146645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -19,9 +19,6 @@ stdenv.mkDerivation rec {
>          --replace "ARFLAGS = -static -o" "ARFLAGS = -cru"
>    '';
>  
> -  nativeBuildInputs = optionals stdenv.hostPlatform.isx86 [ nasm which ];

Please cleanup inputs.
