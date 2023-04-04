From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Tue, 04 Apr 2023 15:03:23 +0000
Message-ID: <222273.c1496133907@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1496133907
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything (that matters) works, and all of the suggestions so far are accounted for

```console
❯ nix-shell torch-shell.nix --command "python torch-compile-tutorial-01.py"
tensor([[ 1.4122, ...
...
❯ nix-build with-my-cuda.nix -A python3Packages.torchWithRocm
/nix/store/7j72k63wv87wy0762ahdp6amwxclcdn2-python3.10-torch-2.0.0
❯ nix-build with-my-cuda.nix -A python3Packages.torch
/nix/store/4zcjyajyy7k1x0ahfl4qfp5b8kjy9y8q-python3.10-torch-2.0.0
```
