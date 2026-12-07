From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: PostgreSQL server is forced to be local
Date: Mon, 07 Dec 2026 23:18:33 +0000
Message-ID: <108386.c7499257498@nixpkgs.nixlore.dev>
In-Reply-To: <108386@nixpkgs.nixlore.dev>
References: <108386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108386#issuecomment-7499257498
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by 1f8385d6d14c (services.miniflux.createDatabaseLocally) and fd3a8eddcb44 (DATABASE_URL no longer required when the database is remote).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
