From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `overrideAttrs` in an overlay duplicates build flags
Date: Mon, 07 Dec 2026 22:18:53 +0000
Message-ID: <136903.c7497917843@nixpkgs.nixlore.dev>
In-Reply-To: <136903@nixpkgs.nixlore.dev>
References: <136903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136903#issuecomment-7497917843
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, gcc built with a no-op `libmpc.overrideAttrs (_: {})` overlay has the same drvPath as plain gcc, so the build flags are no longer duplicated.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
