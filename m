From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 21 Nov 2022 22:10:28 +0000
Message-ID: <202114.c1322716149@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1322716149
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried that and no change unfortunately. 

I wanted to check that the basic approach hasn't changed, right? In the past we've started with the Clang source tree (from the relevant `cling-vXXX` tag), then downloaded the Cling source and put it under `tools/cling`. And then invoked CMake from there.

The last time we did this we *didn't* need a patched LLVM. Is that still the case? It's always been a bit confusing to me since to this day, `cpt.py` seems to be doing stuff with `llvm-cling-patches` in the `fetch-llvm` function...
