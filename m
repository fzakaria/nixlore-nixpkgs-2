From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Sun, 15 Nov 2020 20:14:49 +0000
Message-ID: <102662.c727629359@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-727629359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to compare the jobsets, but I've made an attempt by searching in staging-20.09 and opening the various release jobsets.
Do we have a documented method for comparing these?

Staging stats:

based on eg https://hydra.nixos.org/eval/1626407?filter=x86_64-darwin&compare=1626149&full=#tabs-still-fail
and adding the failure tabs
x86_64-linux: 69 failures
x86_64-darwin: 977 failures
aarch64-linux: still building, haskell works

Release stats:

x86_64-linux: ~160 failures
x86_64-darwin: 921 failures https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-20.09-darwin
aarch64-linux: ~7000 because of broken haskell

##### Conclusion

Seems like a improvement. Will merge base again to check for rebuilds from release-20.09 changes. If those aren't too many, I think we can merge.
What do you think @vcunat @jonringer ?
