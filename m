From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `config.boot.kernelPackages` seemingly ignores nvidia driver override attempts
Date: Mon, 07 Dec 2026 22:18:46 +0000
Message-ID: <128895.c7497914814@nixpkgs.nixlore.dev>
In-Reply-To: <128895@nixpkgs.nixlore.dev>
References: <128895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128895#issuecomment-7497914814
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A working overlay was given in this [comment](https://github.com/NixOS/nixpkgs/issues/128895#issuecomment-914869187): extend the kernel package set with `linuxPackages_zen.extend` instead of overriding it. The second reporter was pointed to it in this [comment](https://github.com/NixOS/nixpkgs/issues/128895#issuecomment-922805938).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
