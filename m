From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Mon, 17 Jul 2023 04:12:03 +0000
Message-ID: <243595.c1637349752@nixpkgs.nixlore.dev>
In-Reply-To: <243595@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#issuecomment-1637349752
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm marking this as ready for review now because I think it could be committed. On aarch64-darwin, I built `kitty` without disabling strictoverflow hardening, and the warning is no longer emitted. I'm still open to feedback on the implementation.
