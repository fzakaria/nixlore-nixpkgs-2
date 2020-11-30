From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: support IPv6 NAT
Date: Mon, 30 Nov 2020 23:49:15 +0000
Message-ID: <104836.c736123877@nixpkgs.nixlore.dev>
In-Reply-To: <104836@nixpkgs.nixlore.dev>
References: <104836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104836#issuecomment-736123877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate for PR authors to squash the commits themselves because:
- If the change doesn't make sense as a single commit, the GitHub squash button can't be used
- It maintains the original SHA1 (making cherry-picking of PR's easier) and potential PGP signature of the PR author

While this may not all apply to this specific PR, I think it's still valuable to be comfortable with `git rebase`ing and `push -f`ing for the future when it does apply.
