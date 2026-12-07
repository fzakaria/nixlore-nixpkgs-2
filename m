From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Mon, 07 Dec 2026 22:20:01 +0000
Message-ID: <133414.c7497944061@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-7497944061
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reporter traced the reboots to the `intel` Xorg driver, see this [comment](https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896744587). With `modesetting`, as the release notes recommend ([comment](https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896653793)), they could no longer reproduce.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
