From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyyaml: 5.4.1 -> 5.4.1.1
Date: Thu, 01 Jul 2021 05:43:17 +0000
Message-ID: <128754.c871938588@nixpkgs.nixlore.dev>
In-Reply-To: <128754@nixpkgs.nixlore.dev>
References: <128754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128754#issuecomment-871938588
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running `nix-build -A pkgsCross.aarch64-multiplatform.python3.pkgs.pyyaml` right now. If that fails, I'll add back `buildPackages.stdenv.cc`.

Doesn't seem to be needed anymore.
