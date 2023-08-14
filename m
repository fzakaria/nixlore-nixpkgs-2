From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow & python3Packages.pillow-simd: Fix cross compilation
Date: Mon, 14 Aug 2023 18:58:25 +0000
Message-ID: <249136.c1677899905@nixpkgs.nixlore.dev>
In-Reply-To: <249136@nixpkgs.nixlore.dev>
References: <249136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249136#issuecomment-1677899905
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see it only gets added if using `setuptools` format, but pillow uses `pyproject`. And I can see many packages that use `pyproject` adding setuptools manually, so it does not seem like I'm doing something crazy here.
