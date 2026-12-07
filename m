From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind: mmap-FIXED(...) failed in UME (load_unixthread1) with error 22 (Invalid argument) errors on macOS
Date: Mon, 07 Dec 2026 22:16:06 +0000
Message-ID: <99900.c7497850017@nixpkgs.nixlore.dev>
In-Reply-To: <99900@nixpkgs.nixlore.dev>
References: <99900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99900#issuecomment-7497850017
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

valgrind is now marked broken on Darwin in its package.nix, so this build failure is no longer something nixpkgs tries to support.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
