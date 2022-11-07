From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: explain+refine test-disablement on darwin
Date: Mon, 07 Nov 2022 07:27:02 +0000
Message-ID: <199980.c1305190623@nixpkgs.nixlore.dev>
In-Reply-To: <199980@nixpkgs.nixlore.dev>
References: <199980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199980#issuecomment-1305190623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that won't work.  The rosetta builds don't trigger `stdenv.buildPlatform.isAarch64`.  It's not normal cross-compilation; for that we wouldn't really need rosetta (just for tests perhaps).  It's similar to how we build i686-linux builds on x86_64-linux machines &ndash; there you also don't have different `buildPlatform`.
