From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Thu, 04 Aug 2022 16:29:17 +0000
Message-ID: <183763.c1205487760@nixpkgs.nixlore.dev>
In-Reply-To: <183763@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#issuecomment-1205487760
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like adopt-openjdk 17 has been stalled on darwin/macOS since march?

https://github.com/NixOS/nixpkgs/pull/165354

Could you try to cherry-pick https://github.com/NixOS/nixpkgs/pull/165354/commits/af9e23d9c7edf2dbfa9cff7fb3e50ff6534781bb for testing tho adopt-openjdk-17 for bootstrapping @AnatolyPopov?

/cc @NixOS/darwin-maintainers
