From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgccjit: libatomic.a(init.o) has no symbols on macOS Big Sur
Date: Mon, 07 Dec 2026 22:16:49 +0000
Message-ID: <117010.c7497867598@nixpkgs.nixlore.dev>
In-Reply-To: <117010@nixpkgs.nixlore.dev>
References: <117010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117010#issuecomment-7497867598
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in this [comment](https://github.com/NixOS/nixpkgs/issues/117010#issuecomment-803691018), the Mach-O stub messages are expected and ignored by the gcc builder. The real error was a ranlib failure on libatomic.a, and libgccjit built on Hydra at the time. There was no follow-up.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
