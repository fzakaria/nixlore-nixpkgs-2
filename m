From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonEmulatorHook: make error message agree with code
Date: Sun, 18 Jun 2023 22:24:21 +0000
Message-ID: <238484.c1596290434@nixpkgs.nixlore.dev>
In-Reply-To: <238484@nixpkgs.nixlore.dev>
References: <238484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238484#issuecomment-1596290434
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this works correctly at the moment because

    pkgsCross.aarch64-multiplatform.buildPackages.buildPackages.stdenv == pkgsCross.aarch64-multiplatform.buildPackages.stdenv
