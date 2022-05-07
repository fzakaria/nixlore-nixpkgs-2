From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/make-derivation: check that all inputs are of an appropriate type
Date: Sat, 07 May 2022 08:42:42 +0000
Message-ID: <157106.c1120167212@nixpkgs.nixlore.dev>
In-Reply-To: <157106@nixpkgs.nixlore.dev>
References: <157106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157106#issuecomment-1120167212
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it can be a string as well: https://github.com/NixOS/nixpkgs/blob/15dab8cb52f2d98adc4ad2e4958d3abc1fe0849e/pkgs/development/tools/xcbuild/wrapper.nix#L89
