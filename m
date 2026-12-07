From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_libsolve_cannot_be_found_by_CMake=E2=80=99s_find=5Fpackage?=
Date: Mon, 07 Dec 2026 22:14:43 +0000
Message-ID: <107430.c7497816326@nixpkgs.nixlore.dev>
In-Reply-To: <107430@nixpkgs.nixlore.dev>
References: <107430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107430#issuecomment-7497816326
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in this [comment](https://github.com/NixOS/nixpkgs/issues/107430#issuecomment-753733637), LibSolv ships a CMake find module, so consumers need CMAKE_MODULE_PATH rather than CMAKE_PREFIX_PATH. PR #107348 merged, and nothing is left to do on the nixpkgs side.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
