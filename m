From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rust-bindgen` build fails when missing `nix-support/libcxx-cxxflags`
Date: Sat, 20 Apr 2024 18:10:47 +0000
Message-ID: <251702.c2067746187@nixpkgs.nixlore.dev>
In-Reply-To: <251702@nixpkgs.nixlore.dev>
References: <251702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251702#issuecomment-2067746187
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been resolved at some point, and my overlay started breaking things. I removed the overlay and `mesa`'s  use of `rust-bindgen` compiles correctly now.
