From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uptade pytest-timeout and x265 derivations
Date: Wed, 09 Sep 2020 23:19:55 +0000
Message-ID: <97527.c689873975@nixpkgs.nixlore.dev>
In-Reply-To: <97527@nixpkgs.nixlore.dev>
References: <97527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97527#issuecomment-689873975
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. nixos-20.03 is the wrong branch, even if this were a backport, it should be release-20.03
2. is this a backport? does `master` have this? if so, please backport with `git cherry-pick -x` as outlined [here](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes).
