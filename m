From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hdbscan: Patch out runtime Cython dependency
Date: Fri, 30 Sep 2022 15:25:03 +0000
Message-ID: <193719.c1263715015@nixpkgs.nixlore.dev>
In-Reply-To: <193719@nixpkgs.nixlore.dev>
References: <193719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193719#issuecomment-1263715015
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, we actually have a hook for this as well:
```nix
  pythonRelaxDeps = [
    "cython"
  ];

  nativeBuildInputs = [
    pythonRelaxDepsHook
  ];
```
No need to change from my point of view.
