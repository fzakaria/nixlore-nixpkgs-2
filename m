From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 12 Jul 2025 18:48:41 +0000
Message-ID: <225743.c3065961344@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3065961344
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems like the issue is on firefox (installed via home-manager `programs.firefox.enable = true`) side but I don’t know what I did wrong here
> 
> Do you see the camera flashlight when using it with my patch?

Yes but only with the `snapshot` software. With firefox or chrome nothing happens.

> For Browser support you also need "Portal Framework"! which will handle access requests, so you get a "allow or deny popup" !IMPORTANT you have to set a backend which supports cameras. This messed me up ealrlier. The default backend for XDG is 'wlr' and that one does not support cams, so you wont get any popup even if you configured everything fine - HAHA ;(
> (...)

I heard about this portal thing but I thought it was something for wayland (I’m on Xorg with awesomewm). I’ll dig that part but I’m not familiar at all, let’s see if I find something. Thanks for the hint
