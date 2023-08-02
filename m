From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambootracker, bambootracker-qt6: 0.6.1 -> 0.6.2
Date: Wed, 02 Aug 2023 22:40:31 +0000
Message-ID: <246769.rc1282479902@nixpkgs.nixlore.dev>
In-Reply-To: <246769.patch.df0cb94e0f80@nixpkgs.nixlore.dev>
References: <246769@nixpkgs.nixlore.dev> <246769.patch.df0cb94e0f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246769#discussion_r1282479902
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -41,14 +43,15 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      qtbase
> -    rtaudio
> +    qtwayland

Oops, Linux-only ofc.
