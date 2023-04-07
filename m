From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 07 Apr 2023 08:24:42 +0000
Message-ID: <209870.c1500064966@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500064966
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any quick ideas?

I filtered for `x86_64-linux` and the common denominator appears to be python.

Among non-python packages on `x86_64-linux` whose dependencies all built, I'm seeing mostly just scattered test failures, and a few really wacky ones like [this](https://hydra.nixos.org/build/214940876/nixlog/1/tail) and [this](https://hydra.nixos.org/build/214913529/nixlog/304/tail).
