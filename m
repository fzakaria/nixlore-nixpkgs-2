From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lint-staged: init at 13.0.3
Date: Fri, 25 Nov 2022 23:00:12 +0000
Message-ID: <201549.c1327922435@nixpkgs.nixlore.dev>
In-Reply-To: <201549@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549#issuecomment-1327922435
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@montchr This should probably target `master` rather than `staging`, since it doesn't have a large rebuild count or anything

Targeting `staging` could also be why OfBorg was trying to build nodejs and stuff on Darwin, if it was building from the staging branch before the Hydra builds were cached during staging-next (not sure if OfBorg rebases before evaluating like nixpkgs-review or not)

There are instructions here for how to rebase between branches while avoiding accidental pings: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging (the example instructions are for `master` -> `staging`, so make sure to swap those before copying commands)
