From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Wed, 23 Sep 2020 05:44:21 +0000
Message-ID: <95824.c697146789@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-697146789
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I propose that we merge this now. This works on NixOS and it would be nice if we could backport this to 20.03 to have a working Tensorflow 2. Remaining issues:

* [Incompatibility with some CUDA capabilities](https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-695751357): I can open a separate PR to update the CUDA capabilities.
* [Does not pick up CUDA on other distributions](https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-692666729). I suspect this is a configuration issue, this PR works for me on one of the Ubuntu machines at work that I tested on. We could open an issue to find out what the problem is.
