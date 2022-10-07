From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/debug: throw functions that have been deprecated since 2018
Date: Fri, 07 Oct 2022 19:49:12 +0000
Message-ID: <194780.r1135008860@nixpkgs.nixlore.dev>
In-Reply-To: <194780@nixpkgs.nixlore.dev>
References: <194780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194780#pullrequestreview-1135008860
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To figure out why functions are deprecated you need to dig through `git blame` history. In this case I could find https://github.com/NixOS/nixpkgs/pull/38368 which contains some explanations. Pinging @Profpatsch for this also seems appropriate
