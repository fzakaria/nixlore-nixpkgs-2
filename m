From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Wed, 27 Jul 2022 10:41:04 +0000
Message-ID: <182980.r1052285710@nixpkgs.nixlore.dev>
In-Reply-To: <182980@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980#pullrequestreview-1052285710
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only unsoundness I can think of is if a nix path somehow ends up in Cargo.lock but not in Cargo.toml. I don't think this is likely (or perhaps even possible). Furthermore, it would just be broken as in nix <2.6 and have a fairly straightforward error and workaround (adding the context to the src input).

Reviewed-by: yorickvP <yorickvP@users.noreply.github.com>
