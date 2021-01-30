From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross: add ppc64le, ppc64le-musl
Date: Sat, 30 Jan 2021 04:22:37 +0000
Message-ID: <111106.c770154682@nixpkgs.nixlore.dev>
In-Reply-To: <111106@nixpkgs.nixlore.dev>
References: <111106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111106#issuecomment-770154682
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good!

We do have a number of failing jobs. It would be nice if someone could systematically go through them and either fix or disable them based on what's wrong:

https://hydra.nixos.org/jobset/nixpkgs/cross-trunk/latest-eval#tabs-still-fail
