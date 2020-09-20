From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.parse: 1.16.0 -> 1.18.0, python-docx: run behave tests
Date: Sun, 20 Sep 2020 18:52:50 +0000
Message-ID: <97737.r492214123@nixpkgs.nixlore.dev>
In-Reply-To: <97737@nixpkgs.nixlore.dev>
References: <97737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97737#pullrequestreview-492214123
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [ ] Minor point in diff still: redundant ``pytest``
* [x] Commits LGTM
* [x] Builds via ``nix-review``: Failed packages fail on ``master``

```
https://github.com/NixOS/nixpkgs/pull/97737
2 packages failed to build:
python38Packages.pytest-bdd terraform-compliance

18 packages built:
nrfutil python27Packages.parse python27Packages.parse-type python27Packages.pyparser python27Packages.pytest-bdd python37Packages.behave python37Packages.parse python37Packages.parse-type python37Packages.pyparser python37Packages.pytest-bdd python37Packages.python-docx python37Packages.radish-bdd python38Packages.behave python38Packages.parse python38Packages.parse-type python38Packages.pyparser python38Packages.python-docx python38Packages.radish-bdd
```
