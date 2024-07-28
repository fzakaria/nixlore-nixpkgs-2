From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper hardeningFlags tests: fix expected behaviour in corner cases, add tests for `stackclashprotection`
Date: Sun, 28 Jul 2024 18:07:07 +0000
Message-ID: <253186.r2203547199@nixpkgs.nixlore.dev>
In-Reply-To: <253186@nixpkgs.nixlore.dev>
References: <253186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253186#pullrequestreview-2203547199
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’m pretty sure you can turn off PIE with Clang? But yeah, I have no idea.

`tests.hardeningFlags-clang` builds on `x86_64-darwin`, `tests.hardeningFlags-gcc` doesn’t but that’s probably unrelated. Looks good to me!

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
