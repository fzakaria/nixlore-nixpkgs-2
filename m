From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sat, 06 Jun 2020 18:30:03 +0000
Message-ID: <89408.rc436290089@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc436273940@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc436273940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436290089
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

Maybe yeah. I'm really unsure on what approach to take here. On the other end of the spectrum, enabling everything, seems a bit overkill too.
