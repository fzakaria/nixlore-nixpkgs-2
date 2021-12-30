From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't mount iphone
Date: Thu, 30 Dec 2021 10:57:02 +0000
Message-ID: <152592.c1002976139@nixpkgs.nixlore.dev>
In-Reply-To: <152592@nixpkgs.nixlore.dev>
References: <152592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152592#issuecomment-1002976139
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, indeed this works... but this is really strange (also the time to restart the service is quite long). Is it an upstream bug or is it NixOs specific?
> 
> Also, I'm realizing that Dolphin does not yet have a support for Iphone (people [reported](https://www.reddit.com/r/kde/comments/m7b04c/accessing_iphone_on_plasma/) that kio-fuse can work on dolphin but I can't find how to install it in NixOs, and some people are working on [kio_afc](https://invent.kde.org/network/kio-extras/-/merge_requests/7). However, as I understand Nautilus should be able to access to the Iphone using gvfs (`gvfs-afc` more precisely, but I've the feeling (to be triple checked!) that in nixpkgs gvfs includes everything?). I tried to run:
> 
> ```
> $ nix-shell -p gnome.nautilus gvfs
> $ nautilus
> ```
> 
> and indeed the iphone appears, however, there is no visible folder containing pictures:
> 
> ![image](https://user-images.githubusercontent.com/2164118/147742273-1c71cda8-63bd-4540-9280-f3cb665f5000.png)
> 
> Any idea what's wrong?

Hmm, that's weird,

I'm able to see my pictures just fine with `gnome.gvfs` and `ifuse`:

![image](https://user-images.githubusercontent.com/20619776/147745782-137bea19-ac7e-4496-a272-bbab78613662.png)
