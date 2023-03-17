From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Fri, 17 Mar 2023 18:42:00 +0000
Message-ID: <221419.c1474259856@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1474259856
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an old https://sourceware.org/legacy-ml/binutils/2018-10/msg00279.html thread that proposed `SOURCE_DATE_EPOCH` change and feedback was to have something like `--enable-deterministic` flag for linker.
