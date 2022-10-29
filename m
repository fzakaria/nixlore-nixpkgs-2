From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc_wrapper: Add `pic` to unsupported hardening flags if on i686 LLVM toolchain
Date: Sat, 29 Oct 2022 21:07:37 +0000
Message-ID: <196013.c1295975682@nixpkgs.nixlore.dev>
In-Reply-To: <196013@nixpkgs.nixlore.dev>
References: <196013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196013#issuecomment-1295975682
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for for not blanket-disabling `pic`. There usually are milder ways to work around build failures for rare package failures.
