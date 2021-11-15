From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Mon, 15 Nov 2021 15:12:38 +0000
Message-ID: <145697.c969008289@nixpkgs.nixlore.dev>
In-Reply-To: <145697@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#issuecomment-969008289
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> linuxPackages_5_15.rtl8812au
> 
> is source from https://github.com/gordboy/rtl8812au-5.9.3.2

Are both projects still maintained? Does the new project only build with new kernels?

> 
> however that doesn't compile of 5.15 , however
> 
> https://github.com/morrownr/8812au-20210629
> 
> apparently does, however , do we swap over or make a new package for this driver?



> 
> I've not got the hardware so hard to test, or leave it for some poor soul to fix later?

If the original kernel maintainer has tested the code and it compiles we might not need to test it ourself.
