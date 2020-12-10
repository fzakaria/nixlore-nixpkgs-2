From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python27Packages.pytestpep8: remove due to pytest v6 incompatibility
Date: Thu, 10 Dec 2020 18:15:57 +0000
Message-ID: <106579.c742701456@nixpkgs.nixlore.dev>
In-Reply-To: <106579@nixpkgs.nixlore.dev>
References: <106579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106579#issuecomment-742701456
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to a draft b/c I didn't realize how widespread its usage is in the tree. It looks like ``pythonPackages.pytestpep8`` only produces a pytest error when pytest is called as ``pytest --pep8``, so maybe it's OK to leave in tree?

E.g. ``python3Packages.mwclient`` builds on ``master``, but adding ``--pep8`` to its checkPhase fails the build.
