From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.8.1_=E2=86=92_1.8.9pre1?=
Date: Thu, 08 Dec 2022 10:21:38 +0000
Message-ID: <194701.c1342471614@nixpkgs.nixlore.dev>
In-Reply-To: <194701@nixpkgs.nixlore.dev>
References: <194701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194701#issuecomment-1342471614
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but it seems you aren’t?

I am confused. I left clear expectations in my previous comment to which I never got a reaction.

> 
> My experience has been that OpenAFS prereleases from the stable branch are at least as reliable as the previous final releases. Ubuntu 18.04 LTS and 20.04 LTS both package OpenAFS prereleases to this day. Meanwhile, with Linux 6.1 being released imminently and [expected](https://lore.kernel.org/lkml/Yz%2FZWBeNZvKenEVM@kroah.com/) to become the next LTS kernel, it’s going to be pretty silly to ship an OpenAFS version that doesn’t even support our default kernel.

Yes, and I ride this exact problem for almost 20 years now. Every 10 or so years, my [favourite-linux-distro] leaps ahead with shiny new default kernels biting my infrastructure, because openafs development just cannot keep up with it. BUT, in those years, I also got bitten twice by messups in prereleases.

Thus my expectations: Please, go ahead and make a separate derivation for the pre-release. Just don't make it the only one available. I know, that I (and everyone else who needs to run openafs stable releases) need to take care that my servers run older kernels for some time. Well, so be it.

> (I do have to wonder, if your infrastructure is so critical that something with a prerelease label can’t be allowed on it, what it’s doing running `nixos-unstable`…?)

This confuses me completely. No one is running servers on nixos-unstable. Would we have merged this PR when you first requested it, the prerelease version would be the only one available in the current nixos release. This is exactly, what I am trying to avoid.
