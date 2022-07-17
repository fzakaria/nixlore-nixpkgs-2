From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: disable stackprotector hardening on 64-bit powerpc during static-only stages of stdenv bootstrap
Date: Sun, 17 Jul 2022 04:12:00 +0000
Message-ID: <168983.c1186393191@nixpkgs.nixlore.dev>
In-Reply-To: <168983@nixpkgs.nixlore.dev>
References: <168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1186393191
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid my previous comment was too optimistic.  This PR is still needed to finish the bootstrap of stdenv.  I had this commit (and several others needed to build powerpc64le stdenv) in my local branch when I tested #169378 and did not realize it.  It wasn't until recently when all the other PRs merged that I was able to get back onto `master`... and realized that we still need this.
