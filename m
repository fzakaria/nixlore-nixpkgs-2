From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lief, python3Packages.lief: 0.12.3 -> 0.13.2
Date: Mon, 11 Sep 2023 04:25:15 +0000
Message-ID: <251414.c1713141840@nixpkgs.nixlore.dev>
In-Reply-To: <251414@nixpkgs.nixlore.dev>
References: <251414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251414#issuecomment-1713141840
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GenericNerdyUsername this doesn't set the GIT_COMMIT_HASH in the version you get something like:
```
>>> import lief;print(lief.__version__)
0.13.2-
```

I'm not sure how to set this variable: https://github.com/lief-project/LIEF/blob/3414ded8cdcbd9705f7871c66c212b15cd74ea69/cmake/LIEFGit.cmake#L10

But that's where it is set.
