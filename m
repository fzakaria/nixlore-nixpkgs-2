From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alot: fix ModuleNotFoundError of '_notmuch_config'
Date: Wed, 23 Mar 2022 10:10:02 +0000
Message-ID: <165255.c1076185120@nixpkgs.nixlore.dev>
In-Reply-To: <165255@nixpkgs.nixlore.dev>
References: <165255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165255#issuecomment-1076185120
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also added `notmuch2` to python-modules, since it was not available as python package. This would be useful for developing `alot` locally.

I can remove this commit and make a new PR with only this change if desired, but since there have been changes to that file, that PR might be weird.
