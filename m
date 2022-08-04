From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Thu, 04 Aug 2022 16:25:15 +0000
Message-ID: <183763.c1205482030@nixpkgs.nixlore.dev>
In-Reply-To: <183763@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#issuecomment-1205482030
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nvm, seems like there is something going on with JDK 17 and darwin/macOS.

https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-978045999

I have no access to that platform, could you try to change that bootstrap version to 17 and check if it works? @AnatolyPopov
