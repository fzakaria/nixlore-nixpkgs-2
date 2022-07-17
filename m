From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] python3Packages.setuptools: add distutils patch to support cross-compilation
Date: Sun, 17 Jul 2022 11:56:34 +0000
Message-ID: <181734.c1186495873@nixpkgs.nixlore.dev>
In-Reply-To: <181734@nixpkgs.nixlore.dev>
References: <181734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181734#issuecomment-1186495873
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @bjornfor says, this will likely only get introduced to hydra along with other big rebuilds so shouldn't really cause any extra builds.

Can confirm this allows `lxml` to be built on nixos x86_64 via `pkgsCross.aarch64-multiplatform`.
