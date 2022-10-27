From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr4_x.runtime.cpp: fix build error due to sourceRoot missing source prefix
Date: Thu, 27 Oct 2022 03:21:14 +0000
Message-ID: <198002.c1292919786@nixpkgs.nixlore.dev>
In-Reply-To: <198002@nixpkgs.nixlore.dev>
References: <198002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198002#issuecomment-1292919786
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review doesn't pick up all the 4.x runtime versions so tested manually with `nix shell .#antlr4_8.runtime.cpp .#antlr4_9.runtime.cpp .#antlr4_10.runtime.cpp .#antlr4_11.runtime.cpp` and they all build.

Added a missing alias for antlr4_10 in all-packages so could actually test it.
