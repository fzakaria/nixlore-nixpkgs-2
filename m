From: "mkohler" <mkohler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.virtualenv fails to build because of dependency on freezegun-1.2.2 not supported for python 2.7
Date: Fri, 21 Oct 2022 03:51:38 +0000
Message-ID: <196784.c1286423135@nixpkgs.nixlore.dev>
In-Reply-To: <196784@nixpkgs.nixlore.dev>
References: <196784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196784#issuecomment-1286423135
X-GitHub-Login: mkohler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to get a working python 2 environment with virtualenv support through nix?

The way I'm handling a project that is being ported from Python 2 to Python 3 is that I'm using a Nixpkgs commit from the 20.09 release to create the Python 2 environment, and a commit from the 22.05 series to create the Python 3 environment.
