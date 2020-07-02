From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Thu, 02 Jul 2020 13:22:16 +0000
Message-ID: <91915.c653002517@nixpkgs.nixlore.dev>
In-Reply-To: <91915@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#issuecomment-653002517
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [ ]  Commits: Squash add maintainer. Remove tokenizers when #91342 is approved

I think it's nice to have that in a commit separate from the version bump.

> python38.transformers: Willing to accept, maybe include pytorch/tensorflow in inputs?? No strong opinion. (also, the 

@pashashocky probably excluded these dependencies intentionally. `transformers` works with either, so I think it's up to the user to pick one. We use transformers with PyTorch and it would be nasty if we had to pull in Tensorflow as an additional dependency every time. Also Tensorflow has had quite a history of being broken frequently in `nixpkgs`.

> spacing in this error message makes me want to file a PR... grr :D )

:laughing: 

> `python37Packages.transformers`: getting the same issue when launched from command-line or via `transformers-cli`. Not sure what's causing this, seems like it's trying to use py38.numpy for some reason??

Let me check.
