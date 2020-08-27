From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Thu, 27 Aug 2020 15:31:14 +0000
Message-ID: <96315.c682023127@nixpkgs.nixlore.dev>
In-Reply-To: <96315@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#issuecomment-682023127
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`afdko` tests where broken on `aarch64`, from a look at their bug tracker it seems to me that `makeotf` and `tx` only work properly on `x86_64` (i. e. tests fail at least on `aarch64` and on `i586`). I've restricted test running in c386ecb952df659550c753103f355f63699aa72b.

Not sure if we should also mark the package as broken on those platforms. At least we only need to build the fonts on one platform…
