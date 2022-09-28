From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySolFC: does not start: "ModuleNotFoundError: No module named 'time.clock'; 'time' is not a package"
Date: Wed, 28 Sep 2022 04:34:08 +0000
Message-ID: <190799.c1260375538@nixpkgs.nixlore.dev>
In-Reply-To: <190799@nixpkgs.nixlore.dev>
References: <190799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190799#issuecomment-1260375538
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this as well. Looks like `time.clock` was removed in Python 3.8, but also the version of PySolFC in `nixpkgs` is three and a half years (and ten minor versions) old so decent chance bumping the package version takes care of it
