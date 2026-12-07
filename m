From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insufficient documentation about usage of services like mysql
Date: Mon, 07 Dec 2026 19:12:52 +0000
Message-ID: <101921.c7493271972@nixpkgs.nixlore.dev>
In-Reply-To: <101921@nixpkgs.nixlore.dev>
References: <101921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101921#issuecomment-7493271972
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in the thread, Nix alone installs packages but does not manage services; running mysql as a service is what the NixOS `services.mysql` module is for. Not a nixpkgs bug.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
