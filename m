From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Fri, 15 Jan 2021 00:04:38 +0000
Message-ID: <93883.c760554900@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-760554900
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any updates to this PR or obstacles? In general I think it would be very useful to have mechanisms to 

1. provide custom `derive*` functions (overriding the current ones if needed) 
2. additional package derivation lists (`my-own-packages.nix`)
3. adjust the lists like `packagesWithNativeBuildInput`

without modifying https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix or https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/generate-r-packages.R. I have an internal mirror of CRAN and a number of proprietary packages, so every time there are updates to that file (I copied it to an overlay) I need to merge my changes to the new version.
