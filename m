From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Fri, 21 Apr 2023 21:51:35 +0000
Message-ID: <226048.c1518365851@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1518365851
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasnaur, you should compare to an evaluation of the specific commit you based your changes on. If you base a branch on master you'll sift through evaluation of nixpkgs:trunk to find that.

And yes, sampling a couple failures is pretty much what you do and then follow the propagated from links usually.

I'm not sure how expected the timeouts are or what to do about them.

Due to the PR veprbl linked I'm unsure whether we would actually see failures from this change. I think it might just link to system frameworks impurely?
