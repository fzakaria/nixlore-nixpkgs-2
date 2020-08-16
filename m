From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fuzzel:_1.3.0_=E2=86=92_1.4.1;_fcft:_0.4.3_?= =?utf-8?q?=E2=86=92_2.2.6?=
Date: Sun, 16 Aug 2020 11:44:11 +0000
Message-ID: <95495.c674516412@nixpkgs.nixlore.dev>
In-Reply-To: <95495@nixpkgs.nixlore.dev>
References: <95495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95495#issuecomment-674516412
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to update `fcft` to 2.2.6 which [fixes font rendering issues](https://codeberg.org/dnkl/fcft/pulls/6) with NixOS's default `freetype` package if subpixel rendering was used, e. g. `fuzzel` was started with an completely opaque background: `fuzzel -b 000000ff -t ffffffff -s a0a0a0ff`.
