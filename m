From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.12 -> 1.16
Date: Fri, 12 Jun 2020 13:45:41 +0000
Message-ID: <90098.rc439427432@nixpkgs.nixlore.dev>
In-Reply-To: <90098.rc438998180@nixpkgs.nixlore.dev>
References: <90098@nixpkgs.nixlore.dev> <90098.rc438998180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90098#discussion_r439427432
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asio/generic.nix b/pkgs/development/libraries/asio/generic.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation {
>      homepage = "http://asio.sourceforge.net/";
>      description = "Cross-platform C++ library for network and low-level I/O programming";
>      license = licenses.boost;
> -    broken = stdenv.isDarwin;  # test when updating to >=1.12.1
> +    broken = stdenv.isDarwin && version < "1.16.1";

Ooh, thank you!
I learned something with that
