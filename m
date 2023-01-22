From: "jesseDMoore1994" <jesseDMoore1994@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Sun, 22 Jan 2023 06:45:00 +0000
Message-ID: <212049.c1399416098@nixpkgs.nixlore.dev>
In-Reply-To: <212049@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#issuecomment-1399416098
X-GitHub-Login: jesseDMoore1994
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I evaluated this locally with `nix-shell -p python3 python3.pkgs.returns -I nixpkgs=.`. I could launch the python interpreter and import the package, but I didn't poke around more. 

I grabbed the dependencies from the pyproject.toml.
https://github.com/dry-python/returns/blob/master/pyproject.toml#L63
