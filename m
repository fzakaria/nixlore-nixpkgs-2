From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Pytorch
Date: Sun, 07 Jun 2020 13:38:55 +0000
Message-ID: <89403.c640220728@nixpkgs.nixlore.dev>
In-Reply-To: <89403@nixpkgs.nixlore.dev>
References: <89403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89403#issuecomment-640220728
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your log (python37Packages.pytorchWithCuda.log) gives exactly the same error for the same symbol...
> 
> 
> 
> So if you now say:
> 
> 
> 
> > Looks like pytorch and batchgenerators build fine on master with Pillow 7.1.2.
> 
> 
> 
> I'll try to rerun a build now

I need to stop posting so late.
I did not realize the same symbol was there. 

And yes, everything seemed to build fine on [hydra](https://hydra.nixos.org/eval/1591688?filter=Pytorch&compare=1591639&full=#tabs-still-succeed).
Though, I suppose there’s a chance this might be an issue with the build environment, though I can’t imagine what that might be.
