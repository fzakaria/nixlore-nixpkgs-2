From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 12:27:16 +0000
Message-ID: <222236.c1477752978@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1477752978
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed, but it should probably be documented, if only because a working (and legible) console during boot is a must, so users may end up having to look for what changed.
> 
> > That said, I would like to eventually remove the alias entirely, but we can't do that right now as things like nixos-hardware set it.
> 
> Agreed. +1
> 
> Would you like me to have a stab at the documentation changes etc? Should I set them to you as a patch file, or as a PR to your branch?

As the PR is quite "urgent", I would suggest we go with the changes you mentioned on which we agree (I pinged @K900 to take over and get this to the finish line) and we merge to deliver the fixes to the channel as it broke font rendering on a lot of machines.
