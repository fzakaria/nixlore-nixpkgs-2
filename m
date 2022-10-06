From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Thu, 06 Oct 2022 19:07:19 +0000
Message-ID: <194753.r1133510676@nixpkgs.nixlore.dev>
In-Reply-To: <194753@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#pullrequestreview-1133510676
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In favor, but needs

1. changelog entry
2. conformant commit messages (see CONTRIBUTING.md)

Rationale: gcrooting IFD derivations is not a solved problem, hacks like this one are possible, but as shown behave unexpectedly; so it seems better to stay with the bad, but understood status quo, rather than a hacky, unclear improvement
