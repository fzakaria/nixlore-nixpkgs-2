From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Sun, 27 Dec 2020 22:17:42 +0000
Message-ID: <102151.c751522442@nixpkgs.nixlore.dev>
In-Reply-To: <102151@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#issuecomment-751522442
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for that. The problem I'm facing is that the pytest version in the master branch of nixpkgs does not support pytest-pep8 anymore. I figured I could merge the master branch to get the new version and try solving the issue...

You can also try opening an upstream issue about it and hope they fix it for you. `pep8` has been deprecated and nowadays python packages seem to be using `pytest-flake8`, probably due to similar problems as what led to `pytest-pep8` being removed from nixpkgs. If they migrate, redoing the package may become easier!
