From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Fri, 22 Sep 2023 15:55:42 +0000
Message-ID: <250809.c1731657136@nixpkgs.nixlore.dev>
In-Reply-To: <250809@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#issuecomment-1731657136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use node2nix, but that generates about 5k lines of nix code, so there's not really a difference to the npm lockfile.

There will be once dependencies are shared with other packages in `node-packages.nix`.



> Also reverting the change now feels like a bad idea since the changes are in the git history now anyways.

I don't care about the got history. This is about the tarball size.
Reverting seems to be the only way to make people even try my suggested solution, so I'll merge https://github.com/NixOS/nixpkgs/pull/256350 in a few hours.
