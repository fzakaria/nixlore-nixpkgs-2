From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Mon, 26 Feb 2024 14:16:32 +0000
Message-ID: <244187.c1964250070@nixpkgs.nixlore.dev>
In-Reply-To: <244187@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#issuecomment-1964250070
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thanegill I think `lib` should move towards not exporting everything under `lib.*`. Though if we really want to go that route, it should be `lib.attrsets.mergeList` or even `lib.attrs.mergeList` instead.

But I fully admit that just starting to not export symbols in `lib.*` anymore is just confusing right now and doesn't really help. So I'd happily merge a PR that exported this function under `lib.*`.
