From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sun, 11 Apr 2021 15:52:02 +0000
Message-ID: <118897.c817329065@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-817329065
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 rustup 1.23.1 supports the new `toml`-format for the `rust-toolchain` file ([link to book](https://rust-lang.github.io/rustup/overrides.html#the-toolchain-file)), and 20.09 is still at 1.22.1, which does not support it. That was my motivation for the backport (maybe @risicle has another?), I'm new to nix and assumed that this would be an OK reason for a backport, but please correct me if I'm wrong! Thank you!
