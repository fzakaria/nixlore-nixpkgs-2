From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 22.2.4
Date: Mon, 21 Nov 2022 03:12:26 +0000
Message-ID: <198222.c1321397207@nixpkgs.nixlore.dev>
In-Reply-To: <198222@nixpkgs.nixlore.dev>
References: <198222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198222#issuecomment-1321397207
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a mismatch in mvnSha256
```
error: hash mismatch in fixed-output derivation '/nix/store/6d4zymv2i2wpm8yp5g5z3jvy0cc7lmsq-dbeaver-22.2.4-maven-deps.drv':
         specified: sha256-iLNdHcXC1EqWtWd446F1nqfW1FfVpl8c81+fFj0RCgY=
            got:    sha256-lql9tx6oK+XEpxpudHd2IXzdJI//pqPG6CLLUOBDuIg=
```
