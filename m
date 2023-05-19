From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages311.pysha3: replace with safe-pysha3
Date: Fri, 19 May 2023 21:23:39 +0000
Message-ID: <232845.c1555267826@nixpkgs.nixlore.dev>
In-Reply-To: <232845@nixpkgs.nixlore.dev>
References: <232845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232845#issuecomment-1555267826
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the import name the same?

Yes, both `pysha3` and `safe-pysha3` provide `sha3` (and monkey-patch `hashlib`). Might still require some patching in `setup.py` like https://github.com/NixOS/nixpkgs/blob/5c8385332672f54002e21c5fdd477c9ee50de876/pkgs/development/python-modules/manticore/default.nix#L61
