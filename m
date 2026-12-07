From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: preStart fails when there are users with a space in their username
Date: Mon, 07 Dec 2026 19:13:13 +0000
Message-ID: <103831.c7493279893@nixpkgs.nixlore.dev>
In-Reply-To: <103831@nixpkgs.nixlore.dev>
References: <103831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103831#issuecomment-7493279893
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by c854b8570285 ("nixos/gitea: use gitea to refresh hooks and keys"): the sed loop over hook paths is gone, `preStart` now runs `gitea admin regenerate hooks`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
