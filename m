From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `nixos/nixpkgs`: Don't check when `_module.args.pkgs` is set
Date: Fri, 23 Jun 2023 17:17:26 +0000
Message-ID: <238136.c1604580722@nixpkgs.nixlore.dev>
In-Reply-To: <238136@nixpkgs.nixlore.dev>
References: <238136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238136#issuecomment-1604580722
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be more urgent than I have previously assumed. Meanwhile the only person I'd expect to be able to readily review this is @infinisil who I believe is either on holiday or preparing to leave now. (I'll be happy to address anything that I might have missed)
Things being what they are, I will take the responsibility to merge this, as leaving the problem unsolved for an extended amount of time would be more harmful than the small risk of introducing a bug with this.
I've review this code myself after a week of it being up for review. Not great, but better than nothing.
If my self review proves to be mistaken, feel free to revert this PR if that solves your problem.
