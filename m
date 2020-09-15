From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Tue, 15 Sep 2020 13:10:17 +0000
Message-ID: <97996.r488660327@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#pullrequestreview-488660327
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] A few unnecessary things in diff
* [x] Commits LGTM
* [x] Partial build tested: ``nix-review -p python27Packages.bcrypt -p mysql-workbench``
* [x] Maybe add ``disabled`` to ``python-modules/bcrypt/default.nix`` to be explicit in the file about where it's supported??

```
https://github.com/NixOS/nixpkgs/pull/97996
2 packages built:
mysql-workbench python27Packages.bcrypt
```
