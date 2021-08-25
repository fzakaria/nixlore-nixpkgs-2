From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python3Packages.versiontag: init at 1.2.0
Date: Wed, 25 Aug 2021 13:23:46 +0000
Message-ID: <135668.r738338086@nixpkgs.nixlore.dev>
In-Reply-To: <135668@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668#pullrequestreview-738338086
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The upstream repo contains [tests](https://github.com/thelabnyc/python-versiontag/tree/master/versiontag/tests). Use `fetchFromGitHub` to get the source
- Add `pythonImportsCheck` as additional safe-guard even if the tests are executed
-  Add `versiontag` to `python-packages.nix`
