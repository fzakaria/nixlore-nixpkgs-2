From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pip: make reproducible
Date: Sat, 31 Oct 2020 12:59:28 +0000
Message-ID: <102222.c719930515@nixpkgs.nixlore.dev>
In-Reply-To: <102222@nixpkgs.nixlore.dev>
References: <102222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102222#issuecomment-719930515
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the notification spam.

@FRidh is there any package beyond pip that is critical to test?

Here are some packages that are now reproducible:
* [x] pythonPackages.bootstrapped-pip
* [x] pythonPackages.pip
* [x] pythonPackages.pytest
* [x] pythonPackages.setuptools
* [x] pythonPackages.wheel
* [x] python3Packages.bootstrapped-pip
* [x] python3Packages.pip
* [ ] python3Packages.pytest # builds but is not reproducible, due to another issue
* [x] python3Packages.setuptools
* [x] python3Packages.wheel
