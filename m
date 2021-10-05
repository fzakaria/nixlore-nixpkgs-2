From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Tue, 05 Oct 2021 21:52:47 +0000
Message-ID: <140627.c934900591@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-934900591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra-check fails now with the following:

```
hydracheck/cli.py:26: error:(B Library stubs not installed for (B"requests"(B (or incompatible with Python 3.9)(B
hydracheck/cli.py:26: note:(B Hint: (B"python3 -m pip install types-requests"(B(B
hydracheck/cli.py:26: note:(B (or run (B"mypy --install-types"(B to install all missing stub packages)(B
hydracheck/cli.py:26: note:(B See https://mypy.readthedocs.io/en/stable/running_mypy.html#missing-imports(B(B
```
