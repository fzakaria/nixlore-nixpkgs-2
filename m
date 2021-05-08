From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages: move platform specific overrides into own configuration files
Date: Sat, 08 May 2021 16:03:13 +0000
Message-ID: <122186.c835413044@nixpkgs.nixlore.dev>
In-Reply-To: <122186@nixpkgs.nixlore.dev>
References: <122186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122186#issuecomment-835413044
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate if someone could review this changes in depth. I've looked over it already, but it's easy to miss stuff when doing refactors like this. I know it's tedious and I'd be very grateful :)

Also I've confirmed that  e8ac57e does not change a single outpath (using [nix-env-diff](https://github.com/openlab-aux/vuizvui/blob/master/pkgs/sternenseemann/rust/nix-env-diff.rs#L100)).
