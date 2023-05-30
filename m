From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnu: use python3Minimal instead of python3
Date: Tue, 30 May 2023 20:12:11 +0000
Message-ID: <234856.c1569027098@nixpkgs.nixlore.dev>
In-Reply-To: <234856@nixpkgs.nixlore.dev>
References: <234856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234856#issuecomment-1569027098
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure what happened here. At one point while working on a configd fix, I ran into an infinite recursion. I thought I modified `default.nix` for xnu, but I obviously didn’t. I dropped this commit from my local branch, and it still doesn’t have an infinite recursion, so I guess that’s fine.

However, I do have an actual fix for xnu. It fails to build with newer clangs due needing `-lc++abi` on one of the programs it builds. I’m going to close this PR and push the correct one. Thanks for the catch!
