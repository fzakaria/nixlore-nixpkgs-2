From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: init at nightly-2020-11-30
Date: Wed, 02 Dec 2020 06:19:19 +0000
Message-ID: <105433.c737019019@nixpkgs.nixlore.dev>
In-Reply-To: <105433@nixpkgs.nixlore.dev>
References: <105433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105433#issuecomment-737019019
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @SuperSandro2000 Fixed your comments. I don't have any Darwin machines available on my end, is there any easy way to test?
> 
> I normally would fix such packages but alsalib is not available on darwin. If upstream does not support it either change platforms to linux only, otherwise mark it broken on darwin for now.

Switched to linux only for now.



> Exactly the same results as @RaghavSood
> 
> The package builds just fine, but any attempt to run an swf file produces
> 
> ```
> Fatal error:
> Ruffle requires hardware acceleration, but no compatible graphics device was found supporting Vulkan, DirectX 12, Metal or Web GPU
> ```
> 
> I don't know whether it is my machine causing problems, or the derivation being incorrect. I have an nvidia GPU, if that helps with investigation.

Also doesn't run on AMD, for some reason wgpu doesn't detect any hw accel, not sure why.
