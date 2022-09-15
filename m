From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.24.4+k3s1 -> 1.25.0+k3s1
Date: Thu, 15 Sep 2022 20:41:46 +0000
Message-ID: <191332.c1248599906@nixpkgs.nixlore.dev>
In-Reply-To: <191332@nixpkgs.nixlore.dev>
References: <191332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191332#issuecomment-1248599906
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my `aarch64-linux` host, k3s.passthru.tests failed too. (Just as with [hydra](https://github.com/NixOS/nixpkgs/pull/191332/checks?check_run_id=8374738104).)
Tests passed in `x86_64-linux`.

For some odd reason, it is building as `musl`. But I don't see a reason it should be musl.
