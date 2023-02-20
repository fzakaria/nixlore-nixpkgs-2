From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-jwt: init at 1.3.1
Date: Mon, 20 Feb 2023 00:28:04 +0000
Message-ID: <216873.c1436148044@nixpkgs.nixlore.dev>
In-Reply-To: <216873@nixpkgs.nixlore.dev>
References: <216873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216873#issuecomment-1436148044
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest-flake8` is unmaintained and currently marked broken, just patch that use out. Keeping the dependencies one per line would make future changes produce cleaner diffs. `meta.maintainers` must be set according to `CONTRIBUTING.md`, and preferably you may add yourself as a maintainer. And the commit message can be `python3Packages.python-jwt: init at 1.3.1` to make ofborg build the correct package (pythonPackages is for python 2 not 3).
