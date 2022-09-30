From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.canonicaljson: add setuptools dependency
Date: Fri, 30 Sep 2022 08:46:59 +0000
Message-ID: <193662.r1126485198@nixpkgs.nixlore.dev>
In-Reply-To: <193662@nixpkgs.nixlore.dev>
References: <193662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193662#pullrequestreview-1126485198
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds for me. Also note that there's a [dependency](https://github.com/matrix-org/python-canonicaljson/blob/main/pyproject.toml#L10) on `setuptools_scm` which probably needs to be added.
