From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmocka: enable tests and set broken for static
Date: Wed, 01 Feb 2023 18:39:52 +0000
Message-ID: <213625.c1412540960@nixpkgs.nixlore.dev>
In-Reply-To: <213625@nixpkgs.nixlore.dev>
References: <213625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213625#issuecomment-1412540960
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, builds for me, macos 10.15, nixos x86_64 inc. `pkgsi686Linux` variant. Unfortunately unable to test `pkgsMusl` variant as `cmake` is broken there at the moment :(

If cmake's error was this:
![image](https://user-images.githubusercontent.com/5861043/216132961-3c60de09-c75c-4895-959c-03e67f50a0f8.png)

`libuv` is fixed at staging already. So it should build.

Re-tested and confirmed: `pkgsMusl.cmake` and `pkgsMusl.cmocka` builds at staging.
