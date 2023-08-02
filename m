From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Wed, 02 Aug 2023 13:24:37 +0000
Message-ID: <245388.c1662208744@nixpkgs.nixlore.dev>
In-Reply-To: <245388@nixpkgs.nixlore.dev>
References: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388#issuecomment-1662208744
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I pushed a new commit that replaces all newly introduced `mkDerivation rec`s with fixpoints. `buildRustPackage` and `buildGoModule` do not support this yet, so can't do that there. I consider changing `rec`s that I did not put there to be out of scope of this PR because that's a lot of package-specific work right there. I hope your objection can be withdrawn now?
