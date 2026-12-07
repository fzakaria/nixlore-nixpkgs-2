From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ruby] bundlerEnv does not respect propagatedBuildInputs
Date: Mon, 07 Dec 2026 15:47:31 +0000
Message-ID: <105079.c7487518683@nixpkgs.nixlore.dev>
In-Reply-To: <105079@nixpkgs.nixlore.dev>
References: <105079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105079#issuecomment-7487518683
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in the thread, propagatedBuildInputs does not add binaries to the user environment; this is expected behaviour and the reporter confirmed it was understood.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
