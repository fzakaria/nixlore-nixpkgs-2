From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Thu, 28 Jan 2021 12:50:12 +0000
Message-ID: <106759.c769031006@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-769031006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/m8wigcw4g7rfxbk0gc8yz7gckw87dwsj-aarch64-unknown-linux-musl-stage-static-gcc-debug-10.2.0.drv` [seems to have regressed too](http://paste.ubuntu.com/p/SVyqwH9cxY/) (which is pulled in for `pkgs.pkgsCross.aarch64-multiplatform.nix`).
