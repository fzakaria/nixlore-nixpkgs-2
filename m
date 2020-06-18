From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 23:20:29 +0000
Message-ID: <90706.rc442551173@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442539851@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442539851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r442551173
X-GitHub-Login: cole-h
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

Makes sense, thanks for the clarification (and for bearing with my nits).
