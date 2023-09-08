From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mypy: ignore broken test on i686
Date: Fri, 08 Sep 2023 20:44:06 +0000
Message-ID: <254021.r1618244260@nixpkgs.nixlore.dev>
In-Reply-To: <254021@nixpkgs.nixlore.dev>
References: <254021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254021#pullrequestreview-1618244260
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, fixes pkgsi686Linux.python310.pkgs.mypy locally. Broadness of the disabling pattern seems fine since it's contained to i686 and there are plenty of other tests running fine, certainly enough for packaging integration.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
