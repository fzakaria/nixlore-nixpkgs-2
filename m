From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 19:09:54 +0000
Message-ID: <188280.c1227656574@nixpkgs.nixlore.dev>
In-Reply-To: <188280@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#issuecomment-1227656574
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The prefix for python is `python310.pkgs` or `python310Packages` right now. 3.9 is still being build but not the default anymore and python2 is completely unsupported.

Yes, I used the python39 prefix in the PR to convey this unbreaks at least the python 3.9 version of the package - meaning if you assemble a python 3.9 environment with sphinx and this PR, you can render docs. Of course, once https://github.com/ikalnytskyi/picobox/issues/55 is fixed, we should relax the version bounds in picobox.

Until the tests pass, I don't want to mark picocom as not broken on 3.10.
