From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 10:49:34 +0000
Message-ID: <139514.c929075271@nixpkgs.nixlore.dev>
In-Reply-To: <139514@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#issuecomment-929075271
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andychu one of the PR included in this PR is to remove the remaining `-i` calls in stdenv. Just letting you know about  it. (the other PR is about enabling inherit_errexit, and the last one about making a more conservative null check). After this the next PRs should be about removing the calls to `extglob`, there are about 20 of them.

@andersk in case you feedback.

@7c6f434c you've expressed interest before in stdenv changes, no worries if you are busy. 

I've tested by building chromium, and so this looks ready to merge. (I'll probably merge the individual PRs, and make the changes there too).
