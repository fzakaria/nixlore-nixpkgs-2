From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 19:41:21 +0000
Message-ID: <127863.c867903555@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867903555
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then it is not the reason why `qmk cli` can't compile the firmwares.

Doesn't `qmk_cli` just calls `bin/qmk`? 

Shell approach is much better if some packages like `pkgsCross.avr.libcCross` can be cached. 
For example, `gcc-arm-embedded` is cached by Hydra and available instantly in the environment.
