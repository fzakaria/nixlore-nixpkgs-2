From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: make it a package rather than an application
Date: Wed, 15 Jun 2022 22:22:59 +0000
Message-ID: <177782.r1008232804@nixpkgs.nixlore.dev>
In-Reply-To: <177782@nixpkgs.nixlore.dev>
References: <177782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177782#pullrequestreview-1008232804
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change makes `pgcli` a Python module. Thus it should be moved to `pkgs/development/python-modules` and in `all-packages.nix` we should use `...toPythonApplication pgcli`.
