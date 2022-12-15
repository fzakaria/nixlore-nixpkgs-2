From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad fails to build
Date: Thu, 15 Dec 2022 22:03:49 +0000
Message-ID: <205363.c1353769936@nixpkgs.nixlore.dev>
In-Reply-To: <205363@nixpkgs.nixlore.dev>
References: <205363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205363#issuecomment-1353769936
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a regression in [mpfr](https://gitlab.inria.fr/mpfr/mpfr/-/issues/1) and it should be fixed by https://github.com/NixOS/nixpkgs/pull/205270/commits/cfe4a8d8702a18389e95c81d89c15adf87bc1b40 and https://github.com/NixOS/nixpkgs/pull/205270/commits/35cff8f5b844144fc83f73d4156e0112cf1e97c5 which are already in staging-next.
