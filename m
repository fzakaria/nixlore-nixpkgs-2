From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release: cache all insecure packages except the worse ones
Date: Mon, 06 Nov 2023 23:36:11 +0000
Message-ID: <233028.c1797034377@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028#issuecomment-1797034377
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I'm not 100% convinced that this is the correct solution, though I am interested in the general problem space. If we do want to track vulnerability status via `knownVulnerabilities`, we absolutely need this. But I don't know that `knownVulnerabilities` is necessarily a good idea, and I would tend to think a complete rework of the semantics is likely needed.

We already apply some weird human-heuristic-based semantics to `knownVulnerabilities` right now, except I think it's very unclear to everyone what those semantics actually are, including to the people making the decisions.
