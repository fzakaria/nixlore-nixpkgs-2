From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 23:48:33 +0000
Message-ID: <144197.c960300367@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-960300367
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't understand the last remaining error. To reproduce:
> 
> ```
> $ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks 
> ```
> 
> Help wanted.

Those seems the path validation errors that I was getting before.

CC @edolstra.
