From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy change: pushing to protected branches is now blocked
Date: Mon, 14 Aug 2023 18:34:41 +0000
Message-ID: <249117.c1677868763@nixpkgs.nixlore.dev>
In-Reply-To: <249117@nixpkgs.nixlore.dev>
References: <249117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249117#issuecomment-1677868763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should disable the auto-merge feature because it works only based on the reviews and completely ignores the OfBorg status. And until we have more solid CI we cannot also require CI checks to pass before merging.
