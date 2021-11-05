From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Fri, 05 Nov 2021 21:36:18 +0000
Message-ID: <125948.c962236433@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-962236433
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can try emitting a warning on stderr from the wrapper and check how visible that is later this week.
> 
> Planning on finishing this?
> 
> --run could be useful here
> 
> https://github.com/NixOS/nixpkgs/blob/9fcf2a8a2cb0f5b78edc8ec7ca877240e7fe3009/pkgs/build-support/setup-hooks/make-wrapper.sh#L21

Thanks for the hint. I was unsure how to best approach this and got busy with other things and your comment was very helpful.

I added warnings now.
