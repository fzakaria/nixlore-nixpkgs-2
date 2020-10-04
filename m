From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Sun, 04 Oct 2020 10:45:46 +0000
Message-ID: <98043.c703236708@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-703236708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've incorporated Guix' method for Julia where the patches are applied on our derivations via overrides, and `USE_SYSTEM_` variables are set to `1`. I got the sha256 of all patches and outdated versions Julia supposedly needs, but I haven't give it a full try. The overrided `gmp`, `libuv` and `libunwind` build, but I haven't checked if llvm builds, and if Julia builds with them.
