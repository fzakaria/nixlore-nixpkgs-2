From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: make pyarrow buildable on darwin
Date: Tue, 31 May 2022 20:16:07 +0000
Message-ID: <175628.c1142599877@nixpkgs.nixlore.dev>
In-Reply-To: <175628@nixpkgs.nixlore.dev>
References: <175628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175628#issuecomment-1142599877
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is one approach to the issue - I tend to find that that most test failures with loopback networking on darwin are due to port collisions, often arising from the builder trying to build the python 3.9 and 3.10 packages at the same time on the same machine. Retries tend to work.
> 
> Another approach to the problem I proposed a while back: #147054

Quite possibly that could be the issue, but I don't know much about pyarrow internals to dig into the issue. I just wanted it to work so I can read parquet files on my mac :)

There were already some disabled tests, so I just followed the pattern.
