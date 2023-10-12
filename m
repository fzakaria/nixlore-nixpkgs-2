From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merkaartor: build with cmake
Date: Thu, 12 Oct 2023 17:08:29 +0000
Message-ID: <259434.rc1357141081@nixpkgs.nixlore.dev>
In-Reply-To: <259434.patch.8d7e66f64693@nixpkgs.nixlore.dev>
References: <259434@nixpkgs.nixlore.dev> <259434.patch.8d7e66f64693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259434#discussion_r1357141081
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
> @@ -32,37 +33,37 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/openstreetmap/merkaartor/commit/1e20d2ccd743ea5f8c2358e4ae36fead8b9390fd.patch";
>        hash = "sha256-aHjJLKYvqz7V0QwUIg0SbentBe+DaCJusVqy4xRBVWo=";
>      })
> +    # https://github.com/openstreetmap/merkaartor/pull/290
> +    ./0001-Fix-build-with-GPSD.patch

```suggestion
    # https://github.com/openstreetmap/merkaartor/pull/290
    (fetchpatch {
      url = "https://github.com/openstreetmap/merkaartor/commit/7dede77370d89e8e7586f6ed5af225f9b5bde6cf.patch";
      hash = "...";
    })
```
