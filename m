From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sat, 06 Jun 2020 15:48:40 +0000
Message-ID: <89408.rc436278739@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc436273940@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc436273940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436278739
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, fetchFromGitHub
> +, pkgconfig
> +, autoreconfHook
> +, curl
> +, lua
> +, openssl
> +, enableUrls ? false

I'm reflecting how this is set when you build from source. I'm not familiar with this lib, so I'm assuming all the non default options are extras.
