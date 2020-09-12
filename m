From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cfn-lint: fix importlib-resources version bounds
Date: Sat, 12 Sep 2020 15:23:06 +0000
Message-ID: <97762.c691505509@nixpkgs.nixlore.dev>
In-Reply-To: <97762@nixpkgs.nixlore.dev>
References: <97762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97762#issuecomment-691505509
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit should be renamed to something like ``pythonPackages.cfn-lint: ...``. Has a large rebuild via ``nix-review``, so I'm not going to build all locally, but tested working with some packages:

``nix-review pr 97762 -p pythonPackages.cfn-lint -p apache-airflow``
```
https://github.com/NixOS/nixpkgs/pull/97762
2 packages built:
apache-airflow python3Packages.cfn-lint
```
