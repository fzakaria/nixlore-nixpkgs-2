From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Mon, 26 Jul 2021 07:20:36 +0000
Message-ID: <131322.c886445434@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886445434
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If they follow semantic versioning then there should not have any bc break. I upgraded my site on netlify and everything works perfectly, just like all the updates.

That's not necessarily true. `0.x`-releases are considered dev-releases and thus can have breaking changes according to semver: https://semver.org/#spec-item-4 (in fact that's why I asked :))
