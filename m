From: "djrmarques" <djrmarques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 24 Apr 2024 11:23:05 +0000
Message-ID: <260754.c2074715892@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2074715892
X-GitHub-Login: djrmarques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello! I have a probably very ridiculous question, but I don't have the knowledge to figure out the answer by myself. Why is it not possible to create nix definition that takes the kernel and bootloader used in Raspbian, and just uses it to boot rpi5?
> > I mean this code here:
> > ```
> > * https://github.com/raspberrypi/firmware
> > 
> > * https://github.com/raspberrypi/linux
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > Also thanks a lot for the very informative thread.
> > EDIT: So I see we are already using the firmware [here](https://github.com/NixOS/nixpkgs/blob/b6f30f1147d13626794733667314885c87f574e6/pkgs/os-specific/linux/firmware/raspberrypi/default.nix#L28). But we are not pulling the kernel right?
> 
> Of course it is possible. Why wouldn't it be possible?

But then, and this is probably coming from my ignorance, I don't understand what is the big problem in supporting rpi5? I mean, it's just a matter of specifying the kernel from Raspbian no? 

Ugly pseudo code incomming:
```nix
boot.kernelPackages = pkgs.linuxPackagesGetKernelFromRaspbian;
```
I don't have an rpi5 to try this out. In fact, I am using this thread to make a decision on if I should buy an Rpi5 or not :D
