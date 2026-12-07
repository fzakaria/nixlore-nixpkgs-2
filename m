From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/loki module lacks a deterministic uid/gid setting
Date: Mon, 07 Dec 2026 22:18:25 +0000
Message-ID: <141687.c7497906406@nixpkgs.nixlore.dev>
In-Reply-To: <141687@nixpkgs.nixlore.dev>
References: <141687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141687#issuecomment-7497906406
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in this [comment](https://github.com/NixOS/nixpkgs/issues/141687#issuecomment-946598917), NixOS deliberately avoids static uids and gids, per RFC 52. Set them in your own configuration if you need them.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
