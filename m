From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.ocsigen=5Fserver:_fix_build;_2.15?= =?utf-8?q?.0_=E2=86=92_2.16.0?=
Date: Sat, 25 Jul 2020 17:30:31 +0000
Message-ID: <93612.c663880576@nixpkgs.nixlore.dev>
In-Reply-To: <93612@nixpkgs.nixlore.dev>
References: <93612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93612#issuecomment-663880576
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current build failure does not seem related to lwt 5: bisection leads to an update of gnumake (0cfe9f3ae25f5c4627664476bececb31e8b0143e).
