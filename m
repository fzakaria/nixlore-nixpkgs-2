From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20200721_ff314f1 -> pre20200829_f156513
Date: Wed, 19 Aug 2020 15:36:08 +0000
Message-ID: <95742.c676500770@nixpkgs.nixlore.dev>
In-Reply-To: <95742@nixpkgs.nixlore.dev>
References: <95742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95742#issuecomment-676500770
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, when I build it locally (with `nix develop` in my git checkout and with `nix-build`) it's not reproducible anymore. I assume this is because the `nix-daemon` on my remote builder is too old (i.e. Nix 2.3).
> 
> @edolstra not sure what we want to do about this tbh.

Tested on Ubuntu: tests pass, binaries work in all my use cases.
