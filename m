From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 10 Apr 2023 08:55:23 +0000
Message-ID: <225401.rc1161558668@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1161322517@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1161322517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161558668
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,93 @@
> +{ stdenvNoCC, lib, writeTextDir, composer, php }@inputs:
> +
> +{ pname
> +, version
> +, buildInputs ? [ ]
> +, nativeBuildInputs ? [ ]
> +, src
> +, vendorOutputHash

`vendorHash` sounds good to me
