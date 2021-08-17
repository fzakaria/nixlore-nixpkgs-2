From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: outdated runner fails silently
Date: Tue, 17 Aug 2021 03:01:31 +0000
Message-ID: <120263.c899955929@nixpkgs.nixlore.dev>
In-Reply-To: <120263@nixpkgs.nixlore.dev>
References: <120263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120263#issuecomment-899955929
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a useful incremental step forward here would be to allow customizing the github-runner package that the nixos module uses: Right now, it hardcodes the one in nixpkgs, which makes it hard to override with an updated version (if that version even works).
