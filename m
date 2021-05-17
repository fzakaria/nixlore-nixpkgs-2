From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.8.0 -> 0.8.1
Date: Mon, 17 May 2021 16:19:18 +0000
Message-ID: <123371.c842457182@nixpkgs.nixlore.dev>
In-Reply-To: <123371@nixpkgs.nixlore.dev>
References: <123371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123371#issuecomment-842457182
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123371` at b4ad7b67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  104 packages marked as broken and skipped:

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

  8482 packages skipped due to time constraints:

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

  1 package built successfully:

- cargo-c

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/rust/cargo-c/default.nix:48:5:
```
   |
48 |     maintainers = with maintainers; [ ];
   |     ^
```
