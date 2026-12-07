From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Singularity install (non-nixOS) fails to run example container
Date: Mon, 07 Dec 2026 22:22:20 +0000
Message-ID: <151916.c7497998492@nixpkgs.nixlore.dev>
In-Reply-To: <151916@nixpkgs.nixlore.dev>
References: <151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151916#issuecomment-7497998492
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in this [comment](https://github.com/NixOS/nixpkgs/issues/151916#issuecomment-1006292530), the suid error is expected outside NixOS: setuid binaries cannot live in the Nix store, and the NixOS singularity module handles it with wrappers.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
