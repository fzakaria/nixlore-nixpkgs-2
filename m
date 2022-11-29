From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.pylsp-mypy: build fails
Date: Tue, 29 Nov 2022 13:01:22 +0000
Message-ID: <203459.c1330619245@nixpkgs.nixlore.dev>
In-Reply-To: <203459@nixpkgs.nixlore.dev>
References: <203459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203459#issuecomment-1330619245
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: the commit mentioned above is not the problem but the fix.
Indeed, https://github.com/python-lsp/pylsp-mypy/commit/99cf687798464f810b128881dbbec82aa5353e04 updates the test to work with the new version of mypy (0.991).

The author has not made a new release yet.
Hence, we have two choices:
1) Disable (temporarily) the tests waiting for the new release of `pylsp-mypy`.
2) Change the `src` and fetch the master branch of the [git](https://github.com/python-lsp/pylsp-mypy).
