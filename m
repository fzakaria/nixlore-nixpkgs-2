From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 14:54:38 +0000
Message-ID: <235226.c1630982635@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1630982635
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed cudatoolkit to cuda_{nvcc,cudart,cccl}.
I've also fixed clangStdenv to clang12Stdenv to prevent accidental breakage with the clang update.
It looks like I didn't need to change backendStdenv.
