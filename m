From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.{calysto-scheme,calysto,yasi}: don't mix python versions
Date: Sat, 08 Apr 2023 16:15:29 +0000
Message-ID: <225219.c1500924194@nixpkgs.nixlore.dev>
In-Reply-To: <225219@nixpkgs.nixlore.dev>
References: <225219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225219#issuecomment-1500924194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain to me what's the problem with using python3.pkgs?

It is strictly forbidden in python-packages because it always refers to python3(.10) even if python3.9 is used.

> I saw that it was quite common and used by nix-init too.

Outside of pythonPackages it is commonly used.

> Also adding the pytest hook?

We want to use it whenever pytest is used ot be able to easily disable tests or test files.
