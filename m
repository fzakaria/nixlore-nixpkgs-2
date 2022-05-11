From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graphviz: 0.19.1 -> 0.20
Date: Wed, 11 May 2022 15:43:09 +0000
Message-ID: <168350.c1123946907@nixpkgs.nixlore.dev>
In-Reply-To: <168350@nixpkgs.nixlore.dev>
References: <168350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168350#issuecomment-1123946907
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

catboost seems like using python2
https://github.com/NixOS/nixpkgs/blob/aefcb8f476980ad813140983e3c40f1701efe68f/pkgs/development/python-modules/catboost/default.nix#L2

I am not sure why catboost is ended up in python-modules while using python2

EDIT:
catboost is patched by `nix-support.patch`, this patch contains PYTHON=python2 hard-coded.
https://github.com/NixOS/nixpkgs/blob/aefcb8f476980ad813140983e3c40f1701efe68f/pkgs/development/python-modules/catboost/nix-support.patch#L26
