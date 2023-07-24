From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mpv:_0.35.1_=E2=86=92_0.36.0?=
Date: Mon, 24 Jul 2023 09:21:14 +0000
Message-ID: <245104.c1647537276@nixpkgs.nixlore.dev>
In-Reply-To: <245104@nixpkgs.nixlore.dev>
References: <245104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245104#issuecomment-1647537276
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Program /private/tmp/nix-build-mpv-0.36.0.drv-0/source/TOOLS/macos-sdk-version.py skipped: feature swift-build disabled

https://github.com/mpv-player/mpv/blob/9e449cc685fd0635ebed906acda0446b43db2f59/meson.build#L1475-L1495

Maybe we need to enable `swiftSupport` on darwin, not just aarch64-darwin?
