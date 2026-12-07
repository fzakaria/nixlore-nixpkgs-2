From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DPDK building fails on arm64
Date: Mon, 07 Dec 2026 23:18:01 +0000
Message-ID: <154492.c7499246081@nixpkgs.nixlore.dev>
In-Reply-To: <154492@nixpkgs.nixlore.dev>
References: <154492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154492#issuecomment-7499246081
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dpdk now defaults to machine = "generic" on aarch64 (203e5461b25a), so the build no longer depends on the build machine's CPU.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
