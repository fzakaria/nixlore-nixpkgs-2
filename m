From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pygments: enable tests
Date: Mon, 29 Mar 2021 09:02:23 +0000
Message-ID: <117886.c809206133@nixpkgs.nixlore.dev>
In-Reply-To: <117886@nixpkgs.nixlore.dev>
References: <117886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117886#issuecomment-809206133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we do this within `5.nix` and `default.nix`?
> This trick only works because these two packages are not in pytest's `propagatedBuildInputs`. That they are not is only apparent from within the expression.

This trick does not work when packages are in propagatedBuildInputs because then pip can think the package is already installed and does not install anything.
