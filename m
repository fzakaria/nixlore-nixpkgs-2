From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test leaves around result link with a flake configuration
Date: Fri, 04 Jul 2025 19:14:42 +0000
Message-ID: <170000.c3037093060@nixpkgs.nixlore.dev>
In-Reply-To: <170000@nixpkgs.nixlore.dev>
References: <170000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170000#issuecomment-3037093060
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this happening again for anyone else? This is happening again for me, at least as far back as nixpkgs unstable commit [30a61f0](https://github.com/NixOS/nixpkgs/commit/30a61f056ac492e3b7cdcb69c1e6abdcf00e39cf)

Yes, it is a regression in `nixos-rebuild-ng`. Opened a PR to fix: https://github.com/NixOS/nixpkgs/pull/422490.
