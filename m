From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest-testmon: 1.0.2 -> 1.0.3"
Date: Mon, 23 Nov 2020 08:19:42 +0000
Message-ID: <103958.c732003695@nixpkgs.nixlore.dev>
In-Reply-To: <103958@nixpkgs.nixlore.dev>
References: <103958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103958#issuecomment-732003695
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is failing on `master` and is causing `mnemosyne` to fail as consequence. Reported as a dependency failure in #104441
> Can we get this merged to master as well?

Ah, before this failed only on staging. I hoped this PR would be merged before the problem hit master, but it looks like it didn't make it. I think it would be fine to PR this change directly to master as well (but busy with other stuff myself right now, so go for it ;) ).
