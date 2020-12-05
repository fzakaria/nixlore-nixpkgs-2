From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Sat, 05 Dec 2020 14:08:46 +0000
Message-ID: <105680.c739255691@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-739255691
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, don't know what this PR is all about, but setuptools needs an update: https://github.com/pypa/setuptools/releases 

`python.pkg.pikepdf` is currently broken and it can also be updated, but that requires `wheel >= 0.35` which is not yet updated (see https://github.com/NixOS/nixpkgs/issues/105974 ). `setuptools>=50` is also required for pikepdf.

I've updated it anyway with `sed -i` to setup.py in https://github.com/NixOS/nixpkgs/pull/105977 .
