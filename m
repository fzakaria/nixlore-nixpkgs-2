From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-arango: Add setuptools to propagatedBuildInputs
Date: Fri, 14 Jul 2023 15:37:19 +0000
Message-ID: <242981.c1636036426@nixpkgs.nixlore.dev>
In-Reply-To: <242981@nixpkgs.nixlore.dev>
References: <242981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242981#issuecomment-1636036426
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of the commit message.

The package name might confuse you, as there is no namespace mentioned in the manual.
Would you please use `python310Packages.python-arango` here?
Also, since default.nix is a fairly common filename, I think it would be clearer to use `propagatedBuildInputs` here.

I mean, `python-arango: Add setuptools to default.nix` -> `python310Packages.python-arango: add setuptools to propagatedBuildInputs`.
