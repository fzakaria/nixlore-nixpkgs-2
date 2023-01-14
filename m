From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Sat, 14 Jan 2023 21:39:45 +0000
Message-ID: <206907.c1382926425@nixpkgs.nixlore.dev>
In-Reply-To: <206907@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#issuecomment-1382926425
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wow, so many `-Wno-error=` annotations! Thank you!
> 
> I feel uneasy about the use after free ones. Dx

Chances are those are false positives: https://gcc.gnu.org/PR104069. Worth a separate look as well, but it should not block a compiler update I'd say.
