From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.14.2 -> 5.15.0
Date: Sat, 05 Sep 2020 16:45:51 +0000
Message-ID: <96619.c687634357@nixpkgs.nixlore.dev>
In-Reply-To: <96619@nixpkgs.nixlore.dev>
References: <96619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96619#issuecomment-687634357
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to open two separate pull requests:

1. Add Qt 5.15 and make it the default for everything except Plasma and KDE Applications, which stay at Qt 5.14. (I know, yet another pull request, I'm sorry.) I think this one can go directly into `master` because it shouldn't be a mass rebuild.
2. Revert Plasma 5.18 to Qt 5.12. This needs to go into `staging` because it is a mass rebuild. This does _not_ need to hold up the release branch because we can always push it into the release staging branch after. (It's a 3-line change, there won't be conflicts.)

I think this meets everyone's needs, and we can get it done quickly.
