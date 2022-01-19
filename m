From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/system/boot): make stage-2 respect `boot.initrd.verbose` flag
Date: Wed, 19 Jan 2022 22:05:20 +0000
Message-ID: <155622.c1016914896@nixpkgs.nixlore.dev>
In-Reply-To: <155622@nixpkgs.nixlore.dev>
References: <155622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1016914896
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good that _I_ didn't start. Pretty sure that would have ended in a dead end for me :) 

Haha yeah, probably, but I guess it's good to identify cases where the actual driver is lacking like this, because the test itself isn't super complicated now.

> Is it OK to use the same configuration (`boot.initrd.verbose`) for stage 2? Technically, stage 2 doesn't happen in initrd. But I thought that there are probably no cases where one wants verbosity in only one of them.

Neither can I, but I'm not super deep into the boot process. Maybe someone like @grahamc knows what's appropriate here?
