From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: pythonXPackages point to pythonXXPackages
Date: Sun, 27 Mar 2022 23:38:57 +0000
Message-ID: <165994.c1080045267@nixpkgs.nixlore.dev>
In-Reply-To: <165994@nixpkgs.nixlore.dev>
References: <165994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165994#issuecomment-1080045267
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will not recursing into these attrsets still mean they will be built by hydra?

python39Packages is recursed in to later
```
  python39Packages = recurseIntoAttrs python39.pkgs;
  python310Packages = recurseIntoAttrs python310.pkgs;
```
