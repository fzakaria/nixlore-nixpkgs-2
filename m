From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/system/boot): make stage-2 respect `boot.initrd.verbose` flag
Date: Wed, 19 Jan 2022 21:53:04 +0000
Message-ID: <155622.c1016900643@nixpkgs.nixlore.dev>
In-Reply-To: <155622@nixpkgs.nixlore.dev>
References: <155622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1016900643
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 

Good that _I_ didn't start. Pretty sure that would have ended in a dead end for me :) 
Is it OK to use the same configuration (`boot.initrd.verbose`) for stage 2? Technically, stage 2 doesn't happen in initrd. But I thought that there are probably no cases where one wants verbosity in only one of them.
