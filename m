From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Wed, 05 Jan 2022 14:05:14 +0000
Message-ID: <153476.c1005713201@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1005713201
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/networking/unbound/python.nix ?

`--with-pyunbound` =/= `--with-pythonmod` The former provides a python module (bindings for libunbound) usable from a standalone python application. The latter makes it possible to hook into unbound (the standalone resolver) using python functions to execute custom transformation on DNS replies for example

https://unbound.docs.nlnetlabs.nl/en/latest/developer/python-modules.html
https://github.com/NLnetLabs/pythonunbound
