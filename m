From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20200721_ff314f1 -> pre20200829_f156513
Date: Wed, 19 Aug 2020 16:03:44 +0000
Message-ID: <95742.c676516249@nixpkgs.nixlore.dev>
In-Reply-To: <95742@nixpkgs.nixlore.dev>
References: <95742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95742#issuecomment-676516249
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on Ubuntu: tests pass, binaries work in all my use cases.

Well I assume you already have a Nix 2.4/3.0 running as `nix-daemon`? The remote builder I used for my first (and only unsuccessful) attempt still runs Nix 2.3 because I prefer a stable release on my servers.

This is just a guess, but seems reasonable looking at the "invalid operation 120" which seems related to the worker-protocol which is (IIRC) also used in the `nix-daemon`.

I think that this can become a problem as a lot of users still use Nix 2.3 for good reasons and will run into the same issues if my theory is right. That's why I'd like to get feedback from  @edolstra on this first before merging this anywhere.
