From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Thu, 17 Dec 2020 12:54:32 +0000
Message-ID: <97145.c747422116@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-747422116
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what its worth, I did some basic testing and this is actually backwards compatible to some degree (i.e. if the compressor is not just an executable but includes arguments), not sure if that's intentional but nice anyway. I can't efficiently test cross sadly :-/ 

I have two nits concerning the documentation though:
* when rendered as man page (`man configuration.nix`) the listing in the description of `boot.initrd.compressor` does not put the items on separate lines, don't know how to fix this either.. 
* currently it says
  > A string representing a command available in stdenv
  
  maybe this could include a pointer to either the [meta data file](pkgs/build-support/kernel/initrd-compressor-meta.nix) or its content?

Anyway these not important points, so feel free to merge from my side.
