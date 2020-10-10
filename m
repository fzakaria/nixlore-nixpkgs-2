From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.8.1 -> 0.10.0; fix Darwin build
Date: Sat, 10 Oct 2020 18:22:17 +0000
Message-ID: <97944.c706591100@nixpkgs.nixlore.dev>
In-Reply-To: <97944@nixpkgs.nixlore.dev>
References: <97944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97944#issuecomment-706591100
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Hi, sorry for taking so long to get back to this! I would have merged it earlier if not for the eval failure; at first I thought the problem was an ofborg issue but clearly I just wasn't reading things properly, or something.

The main thing is that there needed to be a small patch to the testsuite (to fix attempts to do DNS resolution during `checkPhase`) and a small patch to `all-packages.nix` to add a missing `CoreServices` argument. Together, these let the build pass.

I've amended your original commit, and this has been merged to `master` as d892551a834f826875d892519375c480b7fa7de3 (retaining your authorship), so I'll close this. Sorry again about the wait!
