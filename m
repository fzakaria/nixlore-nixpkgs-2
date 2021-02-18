From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't force push to haskell-updates
Date: Thu, 18 Feb 2021 11:36:36 +0000
Message-ID: <113374.c781282175@nixpkgs.nixlore.dev>
In-Reply-To: <113374@nixpkgs.nixlore.dev>
References: <113374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113374#issuecomment-781282175
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that merge conflict on my pull request was caused by `hackage-packages.nix` which I did not touch at all. While force-pushing doesn't guarantee to create merge conflicts, I think it should be avoided as much as possible on a codebase that multiple people are working on.

If the whole point of rewriting history is to remove merge commits then those merge commits can be entirely avoided on the first hand by using the "Rebase and merge" option on GitHub and using `git pull --rebase` instead of `git pull --merge`.
