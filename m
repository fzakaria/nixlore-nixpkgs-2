From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC with -r fails on gcc 8 and earlier
Date: Mon, 07 Dec 2026 19:12:46 +0000
Message-ID: <101956.c7493269417@nixpkgs.nixlore.dev>
In-Reply-To: <101956@nixpkgs.nixlore.dev>
References: <101956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101956#issuecomment-7493269417
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only affected GCC 8 and older. Nixpkgs now ships GCC 13 to 16, and the older versions were removed (`gcc9` is a throw alias since 2025-08), so there is nothing left to fix here.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
