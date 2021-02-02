From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Tue, 02 Feb 2021 09:31:01 +0000
Message-ID: <111551.c771498706@nixpkgs.nixlore.dev>
In-Reply-To: <111551@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#issuecomment-771498706
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we remove the paragraph on amdgpu-pro?
> 
> I think it's extremely misleading for an uninformed user (say, coming from the nVidia world where the proprietary driver is the best and the free one is, at best, subpar).
> 
> Besides besides being proprietary, amdgpu-pro is outdated and has overall worse performance than amgpu+mesa (completely free). I think the only reason for being around _was_ the implementation of the OpenGL 4.0 compatibility profile and the Vulkan implementation: both of which are now provided by mesa or amdvlk (both maintained by AMD itself).
> 
> In addition, it has been in a mostly broken state since ~2018 in Nixpkgs: #33619

I thought about adding a warning in the docs, but maybe we should actually just remove it. I read up on this, and I don't see any reasons to use it these days..
Any opinions?
