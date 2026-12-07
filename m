From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mipsel-linux stdenv does not evaluate from flake
Date: Mon, 07 Dec 2026 22:21:59 +0000
Message-ID: <154277.c7497990663@nixpkgs.nixlore.dev>
In-Reply-To: <154277@nixpkgs.nixlore.dev>
References: <154277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154277#issuecomment-7497990663
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, `(import nixpkgs { system = "mipsel-linux"; }).stdenv` evaluates (gcc-wrapper-16.2.0).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
