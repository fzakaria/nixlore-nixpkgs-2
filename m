From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 19:05:53 +0000
Message-ID: <205190.c1344663603@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1344663603
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #200718 we originally wanted to use `path.relative.normalise`, but I used `path.relativeNormalise` because the doc rendering didn't work with `path.relative.normalise`, it associated the docs with `path.relative` and not `path.relative.normalise`. I created a PR to fix this in nixdoc: https://github.com/nix-community/nixdoc/pull/27, so I'll switch this PR back to `relative.normalise` as originally intended and I'll add this patch to the nixdoc build.
