From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: allow `patchShebangs` during the bootstrap
Date: Mon, 10 Jul 2023 06:24:21 +0000
Message-ID: <242519.c1628316075@nixpkgs.nixlore.dev>
In-Reply-To: <242519@nixpkgs.nixlore.dev>
References: <242519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242519#issuecomment-1628316075
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [failure](https://hydra.nixos.org/build/226934217/nixlog/2/tail) in `texlive.bin.core-big` is fixed by this as well?  The failure does happen soon after running icu-config, but the error messages are weird.  Could this be cheap for you to run, as you have stuff in cache?
