From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 12:43:24 +0000
Message-ID: <117512.c806671532@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806671532
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about so many comments, just one more note that came to mind: the release tarball (not the git repo) includes pre-built HTML documentation in `doc/html`. Depending on NixOS policies, you may want to explicitly install this as well. I guess it would be better if we made it so that a `make install` will do this automatically, but for now it's not the case (partly because building docs is expensive and we don't want to do it for every install during development).
