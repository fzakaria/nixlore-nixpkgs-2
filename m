From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyyaml: 5.4.1 -> 5.4.1.1
Date: Wed, 30 Jun 2021 22:39:26 +0000
Message-ID: <128754.c871772296@nixpkgs.nixlore.dev>
In-Reply-To: <128754@nixpkgs.nixlore.dev>
References: <128754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128754#issuecomment-871772296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nix-build -A pkgsCross.aarch64-multiplatform.python3.pkgs.pyyaml` right now. If that fails, I'll add back `buildPackages.stdenv.cc`.
