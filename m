From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 17 Mar 2023 17:37:55 +0000
Message-ID: <209870.c1474185940@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474185940
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `simavr` on top of `73e9546bf55058bd7aa4a44ad5006c143f39afa1` on `aarch64-linux`. This builds the AVR cross compiler, builds test firmware, then executes the firmware in simulation. All the tests pass which is a good sign. I couldn't find a commit which represented the latest version of these changes and was cached.
