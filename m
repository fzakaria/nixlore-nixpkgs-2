From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: '__cxxabi_config.h' file not found with clang-wrapper
Date: Sat, 16 Sep 2023 21:41:39 +0000
Message-ID: <255487.c1722322079@nixpkgs.nixlore.dev>
In-Reply-To: <255487@nixpkgs.nixlore.dev>
References: <255487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255487#issuecomment-1722322079
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Proposed solution seems reasonable to me. See also [this discussion](https://github.com/NixOS/nixpkgs/pull/216273#discussion_r1327959269) started by @Artturin.

Oh thank you, that makes so much sense, I was also looking at how the monorepo handles things as well as their tests on finding the system include headers and what you said is probably the correct reason.



> Please can you also include the nixpkgs commit hash in the repro (sorry if it's there and I missed it).

Ah, it was the nixpkgs-unstable revision updated just then. Sorry I do not have that, but you can reproduce it with the current master as well. 
`4f99000fde6a54b2e8496760988011032944fe73`
