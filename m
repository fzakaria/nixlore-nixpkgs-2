From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 08:02:40 +0000
Message-ID: <247245.c1666432904@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666432904
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git checkout 793cc9d982415b71cdba729cf779bfc49e9d2ae7`
793cc9d982415b71cdba729cf779bfc49e9d2ae7
then
`git apply - <<< $(curl "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/212795.patch")`
https://github.com/NixOS/nixpkgs/pull/212795
then
`nix-build -A pkgsCross.aarch64-multiplatform.python3Packages.cryptography`

builds OK

Maybe you messed up a merge or something?
