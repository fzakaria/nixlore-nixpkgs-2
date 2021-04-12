From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] medfile: use HDF5 1.12
Date: Mon, 12 Apr 2021 07:50:30 +0000
Message-ID: <119171.rc611402037@nixpkgs.nixlore.dev>
In-Reply-To: <119171.rc611244112@nixpkgs.nixlore.dev>
References: <119171@nixpkgs.nixlore.dev> <119171.rc611244112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119171#discussion_r611402037
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/medfile/default.nix b/pkgs/development/libraries/medfile/default.nix
> @@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1khzclkrd1yn9mz3g14ndgpsbj8j50v8dsjarcj6kkn9zgbbazc4";
>    };
>  
> +  patches = [
> +    ./hdf5-1.12.patch

I built it from scratch so unfortunately no.  Where and how the development of medfile/medfichier happens is a bit unclear how we can work with upstream on this :disappointed:
