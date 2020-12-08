From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlsh output does not include the binary
Date: Tue, 08 Dec 2020 09:01:32 +0000
Message-ID: <106332.c740484514@nixpkgs.nixlore.dev>
In-Reply-To: <106332@nixpkgs.nixlore.dev>
References: <106332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106332#issuecomment-740484514
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three other things:
- The version is way out of date. Couldn't hurt to bump it.
- The tests seem to fail only because `/bin/bash` isn't found. Should be a simple fix.
- [Here](https://logs.nix.samueldr.com/nixos/2020-12-08#1607409860-1607409903;) is an IRC conversation about the problem.
