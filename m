From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: SSL peer certificate or SSH remote key was not OK (60)
Date: Mon, 07 Dec 2026 22:21:23 +0000
Message-ID: <147992.c7497976549@nixpkgs.nixlore.dev>
In-Reply-To: <147992@nixpkgs.nixlore.dev>
References: <147992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147992#issuecomment-7497976549
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Nix installer issue behind a TLS-intercepting proxy, not a nixpkgs one. The workaround is to set NIX_SSL_CERT_FILE at install time, see this [comment](https://github.com/NixOS/nixpkgs/issues/147992#issuecomment-995193642).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
