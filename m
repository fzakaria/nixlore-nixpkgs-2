From: "showierdata9978" <showierdata9978@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpython dev headers
Date: Wed, 02 Nov 2022 13:52:49 +0000
Message-ID: <199037.c1300444955@nixpkgs.nixlore.dev>
In-Reply-To: <199037@nixpkgs.nixlore.dev>
References: <199037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199037#issuecomment-1300444955
X-GitHub-Login: showierdata9978
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's where I was able to find them:
> 
> ```
> ❯ nix build nixpkgs#python310
> ❯ ls result/include/python3.10/
> ```
> 
> Is identifying where they build to enough for your use case, or do you want to use these in a nix derivation? If the latter, making the cpython derivation a [split derivation](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-using-split-packages) seems like the best way to design this according to the documentation, but the cpython derivation is [not trivial](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/default.nix).

i majorly mean the apt pkg on most distros 'python-dev', and that includes the python dev headers, [python/cpython/Include](https://github.com/python/cpython/tree/main/Include),  [python/cpython/Lib](https://github.com/python/cpython/tree/main/Lib), and [python/cpython/PC/](https://github.com/python/cpython/tree/main/PC). (after some testing, and cloning https://github.com/python/cpython, and pulling the needed folders)

https://packages.debian.org/bullseye/python3-dev
