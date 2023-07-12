From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-arango: Add setuptools to propagatedBuildInputs
Date: Wed, 12 Jul 2023 07:25:53 +0000
Message-ID: <242981.c1631988801@nixpkgs.nixlore.dev>
In-Reply-To: <242981@nixpkgs.nixlore.dev>
References: <242981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242981#issuecomment-1631988801
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution!
This seems to be the right solution.

Would you rewrite the commit message and PR title according to the manual?
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes

I wonder how pythonImportsCheck could miss this.
The setuptools used to build may exist during the check.
