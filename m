From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Wed, 08 Mar 2023 01:03:17 +0000
Message-ID: <218143.c1459105392@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1459105392
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does inkscape [fail to build on hydra](https://hydra.nixos.org/job/nixpkgs/gnome/inkscape.x86_64-linux)? I don't see this failure on [staging-next](https://hydra.nixos.org/job/nixpkgs/staging-next/inkscape.x86_64-linux) and [trunk](https://hydra.nixos.org/job/nixpkgs/trunk/inkscape.x86_64-linux), but the error message is taking me to a [GCC13 patch](https://gitlab.com/inkscape/inkscape/-/issues/4123) :upside_down_face:

~~@ofborg build inkscape~~ ah merge conflict
