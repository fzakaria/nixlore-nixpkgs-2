From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc_wrapper: Add `pic` to unsupported hardening flags if on i686 LLVM toolchain
Date: Sat, 15 Oct 2022 20:48:23 +0000
Message-ID: <196013.c1279829608@nixpkgs.nixlore.dev>
In-Reply-To: <196013@nixpkgs.nixlore.dev>
References: <196013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196013#issuecomment-1279829608
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that true in general for i686/LLVM? If not, it's probably more appropriate to set hardeningDisable = "pic" for those packages individually.
