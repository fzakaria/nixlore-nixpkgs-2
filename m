From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use anbox in Nixos?
Date: Tue, 01 Sep 2020 15:32:00 +0000
Message-ID: <96888.c684941298@nixpkgs.nixlore.dev>
In-Reply-To: <96888@nixpkgs.nixlore.dev>
References: <96888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96888#issuecomment-684941298
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't used it recently but Anbox requires some tweaking to the system in order to work (installing a kernel modules, enabling LXC containers, setting up NAT, etc.). There is a NixOS that does that for you, you only have to set `virtualisation.anbox.enable = true`. Then it should just work, for example try
> 
> ```
> anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity
> ```
> 
> Unfortunately there is an issue with recent kernels (#91367), so you must use an older kernel until this is fixed.

Thank you  for your help， I have another problem yet：How to support arm64 arch for anbox ？
