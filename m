From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-json: add tests and make flags
Date: Sat, 10 Sep 2022 03:57:44 +0000
Message-ID: <189423.rc967578611@nixpkgs.nixlore.dev>
In-Reply-To: <189423.rc962313785@nixpkgs.nixlore.dev>
References: <189423@nixpkgs.nixlore.dev> <189423.rc962313785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189423#discussion_r967578611
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -15,19 +15,14 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      pkg-config texinfo
>    ];
>    buildInputs = [
>      guile
>    ];
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

This is addressed in the review with similar changes at #189421 ([comment link](https://github.com/NixOS/nixpkgs/pull/189421#discussion_r962424917)).
