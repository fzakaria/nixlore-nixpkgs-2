From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 30 Jun 2021 14:52:05 +0000
Message-ID: <111616.c871473989@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-871473989
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: it's most likely an issue with ldd when mixing libc versions.

Yep, that's what I just observed as well, when running `nix-shell` on this branch and doing the `ldd` then, it's perfectly fine. Not sure what to do about this, though.

FWIW the symbol seems to have been added in https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=f4cba6ca1e5ff2c229af6d474c3ef2c0df2fae52
