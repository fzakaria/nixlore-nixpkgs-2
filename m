From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 06:06:27 +0000
Message-ID: <90706.rc441987550@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc441974199@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc441974199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r441987550
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> +{ gccStdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +let
> +  stdenv = gccStdenv;

Understood. Maybe add a comment for that as well, then, please :)
