From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Thu, 04 Nov 2021 15:18:37 +0000
Message-ID: <144197.c961146091@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-961146091
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ```
> $ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks 
> ```
> 
> Help wanted.

I've merged #144607, basically deciding that `passthru.tests` and other attributes set through `passthru` should not be part of the find-tarballs.nix thing. This seems sensible to me, but I'm totally ok if anyone thinks we should backtrack on that.
