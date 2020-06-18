From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 23:14:28 +0000
Message-ID: <90706.rc442549450@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442539851@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442539851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r442549450
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,41 @@
> +{ gccStdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +let
> +  stdenv = gccStdenv; # So it builds on Mac

Not sure about why clang doesn't work either, but I was the one who wrote this part, having tested on MacOS and found that the default clang stdenv on Darwin did not work.
