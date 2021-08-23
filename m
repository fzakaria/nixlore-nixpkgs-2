From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonImportsCheck fails to detect missing runtime setuptools dependency
Date: Mon, 23 Aug 2021 08:28:45 +0000
Message-ID: <133032.c903554053@nixpkgs.nixlore.dev>
In-Reply-To: <133032@nixpkgs.nixlore.dev>
References: <133032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133032#issuecomment-903554053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it gets impurely added by https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L124. Either we remove it from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/catch_conflicts/catch_conflicts.py#L9 or we find a way to remove it from the imports hook
