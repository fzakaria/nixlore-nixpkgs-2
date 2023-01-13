From: "wildsebastian" <wildsebastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Fri, 13 Jan 2023 11:50:16 +0000
Message-ID: <149692.c1381748531@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1381748531
X-GitHub-Login: wildsebastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out that it works when I remove `-foptimise-heavily` from https://github.com/NixOS/nixpkgs/blob/518f09f2d0e8829c3ef77c0f535df309f49ed6d9/pkgs/development/haskell-modules/configuration-nix.nix#L943 I do not know enough to explain why this is the case.
