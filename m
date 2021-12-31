From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_gmic-qt:_2.7.1_=E2=86=92_3.0.0?=
Date: Fri, 31 Dec 2021 12:43:54 +0000
Message-ID: <152884.c1003367924@nixpkgs.nixlore.dev>
In-Reply-To: <152884@nixpkgs.nixlore.dev>
References: <152884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152884#issuecomment-1003367924
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's weird it only fails on x86_64-darwin, but works fine on aarch64-darwin.

Actually gmic-qt does not build on aarch64-darwin because qtbase 5.12 is marked as broken on that platform.
