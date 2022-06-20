From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 13 -> 14
Date: Mon, 20 Jun 2022 10:44:52 +0000
Message-ID: <165701.c1160290328@nixpkgs.nixlore.dev>
In-Reply-To: <165701@nixpkgs.nixlore.dev>
References: <165701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165701#issuecomment-1160290328
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring mesa (by pinning it to `llvmPackages_13`), there is only a single regression: `ccls`
I think we can just pin that to `llvmPackages_13`? cc @Mic92 @tobim

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.tiledb
- python39Packages.tiledb

  1 package failed to build:

- ccls

  18 packages built:

- bat-extras.prettybat
- clang-analyzer
- clang-tools
- cloudcompare
- cvise
- grass
- lldb
- lldb_13
- mold
- nominatim
- pdal
- pdal_2_3
- qgis
- qgis-ltr
- tiledb
- txr
- umr
- vscode-extensions.ms-vscode.cpptools

Mesa builds fine as well, I didn’t try using it.
