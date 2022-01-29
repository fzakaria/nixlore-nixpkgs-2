From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python39Packages.sphinx: 4.3.1 -> 4.4.0, add sphinx maintainer team
Date: Sat, 29 Jan 2022 23:45:42 +0000
Message-ID: <155976.c1025008517@nixpkgs.nixlore.dev>
In-Reply-To: <155976@nixpkgs.nixlore.dev>
References: <155976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155976#issuecomment-1025008517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sphinx team contains all the packages which are a direct dependency of sphinx and are part of sphinx org. Basically sphinx plus https://github.com/sphinx-doc/sphinx/blob/4.x/setup.py#L17-L22. Don't ask me why sphinx has those packages extra but it makes no sense for those packages to not be maintained by sphinx. You also could have inherited meta.maintainers from sphinx but that is maybe a infinite recursion, didn't try.
