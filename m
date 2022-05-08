From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: 2.34-115 -> 2.35-30
Date: Sun, 08 May 2022 23:05:31 +0000
Message-ID: <165979.c1120502844@nixpkgs.nixlore.dev>
In-Reply-To: <165979@nixpkgs.nixlore.dev>
References: <165979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165979#issuecomment-1120502844
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also resulted `${glibc.bin}/bin/ldd` is a shell script starting with `!#/bin/bash`

it should be replaced with `!#/bin/sh` <s>or `patchShebangs`'ed</s>
