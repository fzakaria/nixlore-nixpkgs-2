From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 19 Apr 2021 15:16:24 +0000
Message-ID: <117881.c822550931@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-822550931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timeout on x86_64 and I am not sure how we can make it within an hour with the test suite. Failure on aarch64 looks real and it has [tier 1 support](https://julialang.org/downloads/#currently_supported_platforms) and should work. I can only dig up the log for julia_10 though and I would be curious to see julia_16. My fear for aarch64 is that I lack a machine to evaluate it on locally, so it would be a major roadblock. Darwin is still running at the time of writing this.
