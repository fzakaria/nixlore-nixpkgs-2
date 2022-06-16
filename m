From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: make it a package rather than an application
Date: Thu, 16 Jun 2022 21:14:29 +0000
Message-ID: <177782.c1158136340@nixpkgs.nixlore.dev>
In-Reply-To: <177782@nixpkgs.nixlore.dev>
References: <177782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177782#issuecomment-1158136340
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change makes `pgcli` a Python module. Thus it should be moved to `pkgs/development/python-modules` and in `all-packages.nix` we should use `...toPythonApplication pgcli`.

Done. I think it's probably a nix funny-thing that `nix-build -A pgcli` still has a `python` in the store path, because I definitely am using toPythonApplication.....

ie. I think this PR is mergeable but there might be something funny (or just nix being weird) with toPythonApplication.
