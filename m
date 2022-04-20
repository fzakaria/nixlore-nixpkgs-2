From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Wed, 20 Apr 2022 20:41:00 +0000
Message-ID: <167249.c1104437167@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#issuecomment-1104437167
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
could somebody help me with the testing? I am trying to build the `whoogle-search` package locally, but I am getting following error:

```
$ nix-build -A whoogle-search
error: Function called without required argument "attrs" at /home/user/nixpkgs/pkgs/applications/networking/whoogle-search/default.nix:6, did you mean "attr", "ants" or "ats"?
```

What am I doing wrong?
