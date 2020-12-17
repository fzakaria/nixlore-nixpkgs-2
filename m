From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib fails to build on darwin due to test failure
Date: Thu, 17 Dec 2020 11:29:21 +0000
Message-ID: <106694.c747383056@nixpkgs.nixlore.dev>
In-Reply-To: <106694@nixpkgs.nixlore.dev>
References: <106694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106694#issuecomment-747383056
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes all the hydra builders use the daemon and build user separation, but that doesn't really influence the result. I was also able to build it locally with `nix-build --check`, so if you can still reproduce it maybe also try a sandboxed build.
