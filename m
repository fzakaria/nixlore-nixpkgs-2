From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-21.11] firefox, firefox-bin: 100.0.2 -> 101.0; firefox-esr: 91.9.1esr -> 91.10.0esr; spidermonkey: 91.9.1 -> 91.10.0; rust_1_60: init
Date: Tue, 31 May 2022 16:50:09 +0000
Message-ID: <175618.c1142380283@nixpkgs.nixlore.dev>
In-Reply-To: <175618@nixpkgs.nixlore.dev>
References: <175618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175618#issuecomment-1142380283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires a newer rust toolchain (have: 1.57, need: 1.59) on Firefox 101.0.

```
 0:27.54(B checking rustc version... 1.57.0(B(B
 0:27.60(B checking cargo version... 1.57.0(B(B
 0:27.67(B ERROR: Rust compiler 1.57.0 is too old.(B(B
 0:27.67(B (B(B
 0:27.67(B To compile Rust language sources please install at least(B(B
 0:27.67(B version 1.59.0 of the 'rustc' toolchain (or, if using nightly,(B(B
 0:27.68(B at least one version newer than 1.59.0) and make sure it is(B(B
 0:27.68(B first in your path.(B(B
 0:27.68(B (B(B
 0:27.68(B You can verify this by typing 'rustc --version'.(B(B
 0:27.68(B (B(B
 0:27.68(B If you have the 'rustup' tool installed you can upgrade(B(B
 0:27.68(B to the latest release by typing 'rustup update'. The(B(B
 0:27.68(B installer is available from https://rustup.rs/(B(B
 0:27.68(B (B(B
*** Fix above errors and then restart with "./mach build"
builder for '/nix/store/dbxyqhrlhrinijs4f370gv830faigy43-firefox-unwrapped-101.0.drv' failed with exit code 1
