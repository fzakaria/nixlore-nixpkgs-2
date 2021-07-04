From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Sun, 04 Jul 2021 11:51:45 +0000
Message-ID: <129179.c873573926@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873573926
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 of the breakages (`home-assistant`, `nixos-install-tools` and Python 3.8 and 3.9 versions of `intake`) reported by my `nixpkgs-review pr 129179` run (https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873531998) seem to be caused by the change at hand:

> 7 packages failed to build:
> 
> * home-assistant

:warning: Builds on current `master` (ee90478) and on this PR's base (01405e44918d72edd4d1126d9f1f1ab0c7543ca0), so it seems that **this PR breaks it**.

> * nixos-install-tools

:warning: Builds on current `master` (ee90478) and on this PR's base (01405e44918d72edd4d1126d9f1f1ab0c7543ca0), so it seems that **this PR breaks it**.

> * opsdroid

:man_shrugging: Same failure on current `master` (ee90478).

> * python38Packages.ibm-watson

:man_shrugging: Same failure on current `master` (ee90478).

> * python38Packages.intake

:warning: Builds on current `master` (ee90478) and on this PR's base (01405e44918d72edd4d1126d9f1f1ab0c7543ca0), so it seems that **this PR breaks it**.

> * python39Packages.ibm-watson

:man_shrugging: Same failure on current `master` (ee90478).

> * python39Packages.intake

:warning: Builds on current `master` (ee90478) and on this PR's base (01405e44918d72edd4d1126d9f1f1ab0c7543ca0), so it seems that **this PR breaks it**.
