From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miopen: init at 2.18.0-5.3.3
Date: Sun, 27 Nov 2022 13:32:58 +0000
Message-ID: <202476.rc1032932870@nixpkgs.nixlore.dev>
In-Reply-To: <202476.rc1032929607@nixpkgs.nixlore.dev>
References: <202476@nixpkgs.nixlore.dev> <202476.rc1032929607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202476#discussion_r1032932870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +, texlive ? null
> +, doxygen ? null
> +, sphinx ? null
> +, python3Packages ? null
> +, zlib ? null
> +, fetchurl ? null
> +, buildDocs ? false
> +, buildTests ? false

They are probably important to check whether the packaging works out alright. Not sure what "can also be costly" means vs. being actually costly.
