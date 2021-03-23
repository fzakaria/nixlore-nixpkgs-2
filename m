From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: fix Qt wrapping
Date: Tue, 23 Mar 2021 15:43:55 +0000
Message-ID: <117333.c805010227@nixpkgs.nixlore.dev>
In-Reply-To: <117333@nixpkgs.nixlore.dev>
References: <117333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117333#issuecomment-805010227
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. In `all-packages.nix`, it should say `libsForQt5` instead of `libsForQt514` I think.
> 
> That's in the `release-20.09` branch, this PR is against `master` which has `libsForQt5`.

Ah my bad, I was looking at an outdated branch from last year that still had `libsForQt514`. Then everything is looking great!
