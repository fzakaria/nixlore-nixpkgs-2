From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 16:35:54 +0000
Message-ID: <201859.c1334040751@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1334040751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again, I think mostly of the security and maintenance issues comes from the libraries that we ship with Python 2 (basically the whole set of supported Python libraries + a few overrides). Removing them and keeping just a few that are really important (like `configargparse` for `resholve`) shouldn't be a huge maintenance burden IMO.

Why haven't you done so yet? The Python maintainers have created countless PRs in the last 2 years to remove as much Python 2-related code as possible. They're sick of waiting for lazy maintainers to cut Python 2 off completely.
