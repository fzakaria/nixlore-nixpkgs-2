From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Fri, 12 May 2023 13:58:21 +0000
Message-ID: <231252.c1545793175@nixpkgs.nixlore.dev>
In-Reply-To: <231252@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#issuecomment-1545793175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad. Actually `qtile` is both a library and an application.

If it uses buildPythonApplication then it goes into python-modules, otherwise outside and gets converted into a pythonPackages inside of python-modules. Either way it has an entry in both pkgs. and pkgs.pythonPackages.

> Case in point: `qtile-extras` imports `libqtile`.

I am not sure what you mean with that.
