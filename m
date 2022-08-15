From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build apache-airflow fails on macOS with 22.05 and python3
Date: Mon, 15 Aug 2022 11:16:34 +0000
Message-ID: <186649.c1214900281@nixpkgs.nixlore.dev>
In-Reply-To: <186649@nixpkgs.nixlore.dev>
References: <186649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186649#issuecomment-1214900281
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is essentially unmaintained in nixpkgs, which is problematic given its huge dependency tree, which results in easy breakages.

To make this work someone would need to step up, move it out of `python-modules` and work with `packageOverrides` to maintain a working package set for airflow.
