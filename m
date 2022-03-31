From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/basic-eval.yml: try to parallelize
Date: Thu, 31 Mar 2022 19:49:59 +0000
Message-ID: <166599.c1085033824@nixpkgs.nixlore.dev>
In-Reply-To: <166599@nixpkgs.nixlore.dev>
References: <166599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166599#issuecomment-1085033824
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The limit is 20 concurrent jobs. Running 4 in parallel slows down the jobs queue for other PRs. I don't think it matters how fast `basic-eval` is as long as it is faster than `ofborg`.

I don't see that this is an improvement.

https://docs.github.com/en/actions/learn-github-actions/usage-limits-billing-and-administration#usage-limits
