From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lookatme: remove
Date: Thu, 05 May 2022 06:14:56 +0000
Message-ID: <170162.c1118210802@nixpkgs.nixlore.dev>
In-Reply-To: <170162@nixpkgs.nixlore.dev>
References: <170162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170162#issuecomment-1118210802
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AmeerTaweel if you get around to update the package to click v8 you can reinstate this and fetchpatch the PR (doesn't matter if it's not merged upstream). Gonna merge this for now since we should cleanup python2 as much as possible.

Maybe it'd even be possible to use click v7 with python3, using a package override possibly.
