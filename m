From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Mon, 05 Jul 2021 18:05:31 +0000
Message-ID: <129179.c874264233@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-874264233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on [47cd2dc](https://github.com/NixOS/nixpkgs/commit/47cd2dc73941a383bebdd2438e6a5bc6fdecaa72) (this PR's revision) those builds _succeed_. Maybe those build errors are nondeterministic / intermittent or for some reason specific to `nixpkgs-review`?

nixpkgs-review always merges against master.

We can't merge this PR if it breaks home-assistant.

Also the release notes entries at the end will produce conflicts none end.
