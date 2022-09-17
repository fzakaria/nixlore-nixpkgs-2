From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rizin: 0.4.0 -> 0.4.1
Date: Sat, 17 Sep 2022 12:46:50 +0000
Message-ID: <191582.c1250065222@nixpkgs.nixlore.dev>
In-Reply-To: <191582@nixpkgs.nixlore.dev>
References: <191582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191582#issuecomment-1250065222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Slight surprised nobody in nixpkgs has come across the need to inject extra python dependencies into meson before.

One of the dearest features of Meson is never ever expose Python - or any details of implementation language - to the end user (what if someone recreates a Meson evaluator in Lisp or Ruby? Or even in [C99](https://muon.build/)?). 

We should be impressed by the need of this injection - and treat it as a bug-until-proof-otherwise.
