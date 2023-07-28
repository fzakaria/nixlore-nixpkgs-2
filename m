From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: splice python within python3Packages.callPackage
Date: Fri, 28 Jul 2023 03:36:20 +0000
Message-ID: <245475.c1654940877@nixpkgs.nixlore.dev>
In-Reply-To: <245475@nixpkgs.nixlore.dev>
References: <245475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1654940877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-diff` of `pkgsCross.aarch64-multiplatform.python3Packages.cryptography` with #212795 (green) and with both #212795 and this PR (red):

![python-diff](https://github.com/NixOS/nixpkgs/assets/54836058/ee1862f4-7803-450c-a02f-45f24176b6fe)
