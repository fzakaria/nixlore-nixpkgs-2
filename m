From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: Fix cargoSha256
Date: Mon, 17 May 2021 11:04:52 +0000
Message-ID: <123348.c842232270@nixpkgs.nixlore.dev>
In-Reply-To: <123348@nixpkgs.nixlore.dev>
References: <123348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123348#issuecomment-842232270
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123348` at 6f6d5c79 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  162 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aqemu
- asymptote
- autotrace
- bareos
- belle-sip
- bonfire
- cassandra_2_1
- cassandra_2_2
- cvc4
- ...

  8714 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agdaPackages.agda-categories
- ...

  3 packages built successfully:

- cargo-c
- libheif
- rav1e

--------

Result of `nixpkgs-review pr 123348` at 6f6d5c79 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  110 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aqemu
- autotrace
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- ...

  8975 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agda (agdaPackages.agda)
- ...

  3 packages built successfully:

- cargo-c
- libheif
- rav1e

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/rust/cargo-c/default.nix:48:5:
```
   |
48 |     maintainers = with maintainers; [ ];
   |     ^
```
