From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 16:25:04 +0000
Message-ID: <104201.c730486680@nixpkgs.nixlore.dev>
In-Reply-To: <104201@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#issuecomment-730486680
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pkgsCross.raspberryPi.python3.pkgs.numpy
error: --- EvalError ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
at: (74:34) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/development/interpreters/python/cpython/default.nix

    73|     pythonPackagesHostHost = pkgsHostHost.${pythonAttr};
    74|     pythonPackagesTargetTarget = pkgsTargetTarget.${pythonAttr};
      |                                  ^
    75|   };

attribute 'python38' missing
(use '--show-trace' to show detailed location information)
```
