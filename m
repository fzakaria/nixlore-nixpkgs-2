From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver fails to start with fonts.fontDir.enable = true;
Date: Mon, 07 Dec 2026 19:12:25 +0000
Message-ID: <101196.c7493260805@nixpkgs.nixlore.dev>
In-Reply-To: <101196@nixpkgs.nixlore.dev>
References: <101196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101196#issuecomment-7493260805
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed since 4787ebf7ae2a (NixOS 23.05): when the X server is enabled, `xserver.nix` now adds `font-misc-misc` (the `fixed` font) to `fonts.packages` unconditionally, so it no longer depends on the default fonts being enabled.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
