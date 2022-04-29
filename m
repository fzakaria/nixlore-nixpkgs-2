From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python39Packages.nest-asyncio: 1.5.4 -> 1.5.5
Date: Fri, 29 Apr 2022 14:33:50 +0000
Message-ID: <170517.r957829558@nixpkgs.nixlore.dev>
In-Reply-To: <170517@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517#pullrequestreview-957829558
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@fabaff Could you please split this PR? E.g. the changes to `einops` aren't relevant to `nest-asyncio` and are mostly cosmetic (the issue with einops PyTorch tests occurs irregardless to `format = "setuptools"` and `disabled = pythonOlder "3.7"`).
