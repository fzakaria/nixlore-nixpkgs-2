From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support/cc-wrapper:_pass_in_non-existent_?= =?utf-8?q?--sysroot=3D_to_untangle=E2=80=A6?=
Date: Sat, 28 Jan 2023 16:41:05 +0000
Message-ID: <210004.c1407436527@nixpkgs.nixlore.dev>
In-Reply-To: <210004@nixpkgs.nixlore.dev>
References: <210004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1407436527
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top of the above fixes for `staging-next` proposed full revert against `staging`: https://github.com/NixOS/nixpkgs/pull/213185 . 

There are too many subtle changes that need to be handled one by one: library search paths, include search path order, bootstrap overrides and sequencing. `--sysroot=` is too blunt for it.
