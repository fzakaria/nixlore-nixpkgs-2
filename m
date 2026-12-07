From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: extraApps url file caching error
Date: Mon, 07 Dec 2026 23:16:44 +0000
Message-ID: <170719.c7499218180@nixpkgs.nixlore.dev>
In-Reply-To: <170719@nixpkgs.nixlore.dev>
References: <170719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170719#issuecomment-7499218180
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how Nix fixed-output derivations work: the store path is keyed by the hash, so an unchanged hash reuses the cached download whatever the URL (as explained in this thread).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
