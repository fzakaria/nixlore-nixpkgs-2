From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_gmic-qt:_2.7.1_=E2=86=92_3.0.0?=
Date: Fri, 31 Dec 2021 07:36:27 +0000
Message-ID: <152884.c1003296924@nixpkgs.nixlore.dev>
In-Reply-To: <152884@nixpkgs.nixlore.dev>
References: <152884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152884#issuecomment-1003296924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mismatch only seems to happen on Darwin. `nix-build -A gmic-qt.gmic-community --check` passes on NixOS. Maybe case-insensitivity issue? cc @NixOS/darwin-maintainers
