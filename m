From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 19:38:29 +0000
Message-ID: <122201.c835485312@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835485312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blaggacao Are you running `nixUnstable`? That one is known to be unstable in that sense as well. `nix-shell -p nix` probably won't help because of a change in the protocol that breaks logging to Nix 2.3...

`nix-build` isn't _great_ for concurrent logs, so you may want to take a clue from the final line (which drvs failed) and work from there.
