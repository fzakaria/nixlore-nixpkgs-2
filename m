From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyelftools: 0.26 -> unstable-09-23
Date: Thu, 01 Oct 2020 06:42:58 +0000
Message-ID: <99202.rc498015577@nixpkgs.nixlore.dev>
In-Reply-To: <99202.rc498015214@nixpkgs.nixlore.dev>
References: <99202@nixpkgs.nixlore.dev> <99202.rc498015214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99202#discussion_r498015577
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
> @@ -1,31 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "ab84e68837113b2d700ad379d94c1dd4a73125ea";
> +    sha256 = "sha256-O7l1kj0k8bOSOtZJVzS674oVnM+X3oP00Ybs0qjb64Q=";
>    };
>  
>    checkPhase = ''
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" test/external_tools/readelf
>      ${python.interpreter} test/all_tests.py

```
https://github.com/NixOS/nixpkgs/pull/99202
2 packages failed to build:
esphome platformio

7 packages built:
pwndbg pwntools python27Packages.pwntools python27Packages.pyelftools python37Packages.pwntools python37Packages.pyelftools python38Packages.pyelftools
```
