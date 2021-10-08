From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Fri, 08 Oct 2021 08:27:46 +0000
Message-ID: <140627.c938448500@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-938448500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python3Packages.pyls-mypy depends on python3Packages.python-language-server which does not support python39. So pyls-mypy only builds using Python38 (or lower?).

yes, but you don't need to change anything for pyls-mpypy as disabled/broken propagates.

Also please drop the hypothesis update again. It is a core part of the python eco system and causes a mass rebuild and probably breakages. We should bump it in a python-unstable run.
