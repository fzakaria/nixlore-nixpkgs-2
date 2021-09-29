From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Wed, 29 Sep 2021 08:03:04 +0000
Message-ID: <138407.c929936529@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-929936529
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Ah, I guess we're effectively saying the same thing, just from different angles.

My thinking was: while eval errors are unfortunate, they are possible to clean up by hand (which we currently sometimes have to do before merging `haskell-updates` for similar reasons).  But having derivations removed (like `haskellPackages.http-client_0_7_8` in my example above) just isn't something that would work for the release branches.  It doesn't seem like something that would be fixable by hand, since it could potentially be hundreds of Haskell packages.
