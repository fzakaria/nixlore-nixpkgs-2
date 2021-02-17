From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.1 -> 0.9.3
Date: Wed, 17 Feb 2021 16:15:29 +0000
Message-ID: <113399.c780669997@nixpkgs.nixlore.dev>
In-Reply-To: <113399@nixpkgs.nixlore.dev>
References: <113399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113399#issuecomment-780669997
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the bot hit an issue with cvxpy on aarch64: https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.cvxpy.aarch64-linux. ~We may need to disable a test there.~ (When I wrote that I only saw the one test that was off by only a very small amount. I agree the first failure is more concerning).
