From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 1.4.0 -> 2.1.0
Date: Sat, 02 Sep 2023 12:18:57 +0000
Message-ID: <220579.c1703817176@nixpkgs.nixlore.dev>
In-Reply-To: <220579@nixpkgs.nixlore.dev>
References: <220579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220579#issuecomment-1703817176
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This should probably include update of python package since it is built from the same `src`. The following `./use-nixpkgs-pybind11.patch` applies fine on x86_64-linux for me, resulting in successful build:
> 
> It did not apply cleanly here.

Well, perhaps I messed up somewhere, it seemed to work in derivation with src and patches updated via `overrideAttrs`.
Anyways, thanks for taking care of that one!
