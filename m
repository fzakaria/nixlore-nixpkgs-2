From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.23.4 -> 1.25.1
Date: Wed, 31 Aug 2022 11:40:17 +0000
Message-ID: <182311.c1232823990@nixpkgs.nixlore.dev>
In-Reply-To: <182311@nixpkgs.nixlore.dev>
References: <182311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182311#issuecomment-1232823990
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole of tinycc didn't actually need fixing for darwin. When building just `libtcc.a` fixing the VERSION conflict was enough but main tcc is still broken.

I had it working in a VM but It'd be good to also wait for ofborg

cc: @joachifm @AndersonTorres 
LMK if you're happy with the tinycc change or if it should be done differently
