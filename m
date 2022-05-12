From: "guilhermehas" <guilhermehas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Bug_compiling_using_Agda_when_Unicode_=E2=9F=A8=E2=9F=A9_is?= =?utf-8?q?_in_file_system?=
Date: Thu, 12 May 2022 22:33:04 +0000
Message-ID: <172752.c1125478459@nixpkgs.nixlore.dev>
In-Reply-To: <172752@nixpkgs.nixlore.dev>
References: <172752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172752#issuecomment-1125478459
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fix: `export LANG=C.UTF-8`. I wonder if that should be done by default somewhere.

It worked here, but I will let it open because it is already not fixed in Agda or in something inside nixpkgs (such as mkDerivation).
