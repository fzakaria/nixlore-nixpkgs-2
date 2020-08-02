From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.uranium name squatted by Ultimakers Uranium package
Date: Sun, 02 Aug 2020 08:19:22 +0000
Message-ID: <94498.c667644359@nixpkgs.nixlore.dev>
In-Reply-To: <94498@nixpkgs.nixlore.dev>
References: <94498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94498#issuecomment-667644359
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pypi should be the authoritative place for package names.

I don't particularly care about the package names.  Though it is of course disruptive when they change.

However, the python package names in nixpkgs already do not correspond to the pypi package names.
 - Sometimes the capitalization differs, `PyYAML` vs. `python3Packages.pyyaml`
 - Sometimes dashes are used instead of underscores, `aiohttp-socks` vs. `python3Packages.aiohttp_socks`
 - Sometimes parts of the name are dropped, `python-dateutil` vs. `python3Packages.dateutil`

We also have other packages that are not on pypi, such as `python3Packages.pythonocc-core`.  How should these be named if there is no pypi name?

I think it would be nice to change the nixpkgs package names so that they match the pypi package names where possible (i.e. `PyYAML`, etc.).  But I don't think we should rename existing packages just because they haven't been published on pypi.
