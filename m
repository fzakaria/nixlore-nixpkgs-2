From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: 3.8.6 -> 3.9.2
Date: Tue, 20 Jun 2023 16:18:19 +0000
Message-ID: <238746.rc1235504723@nixpkgs.nixlore.dev>
In-Reply-To: <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev> <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746#discussion_r1235504723
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      '';
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "1qwgvz6l5wia8q5824c9f3iwyapfskljhqf1z09fw6jjj1jy3b15";
> +    outputHash = "sha256-rRLsCTY3fEAvGRDvNXqpjac2Gb5fdlyhK2wTK5CVN9k=";

This was not up-to-date at all. Opened a PR about the plugin versions anyway: martinpaljak/GlobalPlatformPro#321
