From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move --enable-deterministic-archives flag into GNU wrapper
Date: Wed, 06 Oct 2021 21:18:31 +0000
Message-ID: <138289.c937156627@nixpkgs.nixlore.dev>
In-Reply-To: <138289@nixpkgs.nixlore.dev>
References: <138289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138289#issuecomment-937156627
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked stripping with `stdenv`, `clangStdenv` and `pkgsLLVM.stdenv` (`pkgsLLVM.python3` works as well!). So it seems all is good.
