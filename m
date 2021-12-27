From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 27 Dec 2021 12:37:35 +0000
Message-ID: <118661.c1001549870@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-1001549870
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, could we do a retry after 30 seconds on author+committer commits, also on «Merge pull request #» commits?

Presumably checking that «cherry picked from» have the same diff is harder.

[Also, how come GitHub does not think I am participating in this issue and how to change its mind so that the notifications get sorted properly…]
