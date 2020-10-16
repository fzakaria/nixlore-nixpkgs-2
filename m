From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] ipfs: Add 0.7.0 in addition
Date: Fri, 16 Oct 2020 22:38:45 +0000
Message-ID: <100676.c710683371@nixpkgs.nixlore.dev>
In-Reply-To: <100676@nixpkgs.nixlore.dev>
References: <100676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100676#issuecomment-710683371
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi I thought about that, but I feel seeing that this is just on a release branch with bounded life, it would be a premature abstraction not with the effort. Also, suppose 0.8 comes out before 21.03 requiring more invasive changes?

\[Conversely, I think the more permanent duplication of LLVMs, GCCs, etc. is a problem, and deduplicating those would be a great use of time.\]

> Otherwise, looks good to me.

OK, will merge.

@fabianhjr I don't want to bump the default major version on a stable branch, that's all.
