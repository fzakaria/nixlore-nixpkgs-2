From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add hack to fix cmake canExecute cross-compilation
Date: Tue, 10 Oct 2023 09:18:20 +0000
Message-ID: <251853.c1754793525@nixpkgs.nixlore.dev>
In-Reply-To: <251853@nixpkgs.nixlore.dev>
References: <251853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251853#issuecomment-1754793525
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing now: `nix-build -A pkgsStatic.libjpeg_turbo`

[build.log](https://github.com/NixOS/nixpkgs/files/12855130/build.log)
