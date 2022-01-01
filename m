From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: disable glx on darwin by default
Date: Sat, 01 Jan 2022 22:52:43 +0000
Message-ID: <152995.c1003631130@nixpkgs.nixlore.dev>
In-Reply-To: <152995@nixpkgs.nixlore.dev>
References: <152995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152995#issuecomment-1003631130
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cherry-picked back to master, this builds for me, macos 10.15, nixos x86_64 & aarch64.

This branch is based off merge base of the current master and staging.

> Output on macos still appears to retain a reference to mesa though. Perhaps this is fixed in staging?

Missed a reference in `NIX_CFLAGS_COMPILE`.
