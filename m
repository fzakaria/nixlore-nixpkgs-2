From: "madscientist159" <madscientist159@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 01 Aug 2022 20:36:34 +0000
Message-ID: <170215.c1201694530@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1201694530
X-GitHub-Login: madscientist159
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > RISC-V will be an interesting litmus test here.
> 
> Don't get your hopes up. RISC-V is open in ways that only matter if you own a chip fab. _All_ 64-bit RISC-V systems currently for sale require closed-source, privileged binary blobs.

I'm very well aware of that, being one of the main voices in support of open firmware POWER systems vs. blob-infested RISC-V SoCs for exactly that reason! :wink: 

It's also the exact reason I find it an interesting litmus test -- if a Widebine binary suddenly appears and RISC-V support is merged by Google, it's a very strong indicator that the reasons outlined by myself and others for lack of POWER support are in fact correct.
