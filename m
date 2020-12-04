From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sslyze: 3.0.0 -> 3.1.0
Date: Fri, 04 Dec 2020 20:40:44 +0000
Message-ID: <105905.c739007958@nixpkgs.nixlore.dev>
In-Reply-To: <105905@nixpkgs.nixlore.dev>
References: <105905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105905#issuecomment-739007958
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 105905` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 5 packages built:

A test for `random2` (`sslyze` -> `faker` -> `random2`) fails due to [a change introduced in Python 3.9](https://docs.python.org/3/library/random.html#random.getrandbits). I added a commit which patches `random2` accordingly. Should be fine now.
