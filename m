From: "ghedamat" <ghedamat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir iex segfaults on Apple m1
Date: Sun, 06 Feb 2022 15:50:59 +0000
Message-ID: <130665.c1030859645@nixpkgs.nixlore.dev>
In-Reply-To: <130665@nixpkgs.nixlore.dev>
References: <130665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130665#issuecomment-1030859645
X-GitHub-Login: ghedamat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polynomialspace sorry for the late reply.

I verified 2 days ago that if Nix is installed in aarch64 "mode" things work fine

if one instead installs Nix passing x86_64 as the arch
```
arch -arch x86_64 sh <(curl -L https://nixos.org/nix/install)
```
(which we have to do at work for other reasons)

then it's still broken, this is very much in line with the fact that this is an issue with Rosetta2

thanks again!

It might be ok to close this given the limited scope and that there's a fix if one uses the "right" arch
