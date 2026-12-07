From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.formats.json` alters integers in options due to use of `jq`
Date: Mon, 07 Dec 2026 22:21:31 +0000
Message-ID: <148824.c7497979433@nixpkgs.nixlore.dev>
In-Reply-To: <148824@nixpkgs.nixlore.dev>
References: <148824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148824#issuecomment-7497979433
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, `(formats.json {}).generate` with 165998239273844736 writes the exact integer.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
