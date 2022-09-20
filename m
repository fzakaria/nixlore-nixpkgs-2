From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] firefox-unwrapped: 104.0.2 -> 105.0; firefox-esr-102-unwrapped: 102.2.0esr -> 102.3.0esr
Date: Tue, 20 Sep 2022 15:51:27 +0000
Message-ID: <192093.c1252557390@nixpkgs.nixlore.dev>
In-Reply-To: <192093@nixpkgs.nixlore.dev>
References: <192093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192093#issuecomment-1252557390
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error:
```
0:10.65(B ERROR: Rust compiler 1.60.0 is too old.(B(B
 0:10.65(B (B(B
 0:10.65(B To compile Rust language sources please install at least(B(B
 0:10.65(B version 1.61.0 of the 'rustc' toolchain (or, if using nightly,(B(B
 0:10.65(B at least one version newer than 1.61.0) and make sure it is(B(B
 0:10.65(B first in your path.(B(B
 0:10.65(B (B(B
 0:10.65(B You can verify this by typing 'rustc --version'.(B(B
 0:10.65(B (B(B
 0:10.65(B If you have the 'rustup' tool installed you can upgrade(B(B
 0:10.65(B to the latest release by typing 'rustup update'. The(B(B
 0:10.65(B installer is available from https://rustup.rs/(B(B
 0:10.65(B (B(B
*** Fix above errors and then restart with "./mach build"
```
