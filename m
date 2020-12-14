From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Mon, 14 Dec 2020 22:12:31 +0000
Message-ID: <97145.c744743015@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-744743015
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > just passes the path via the kernel cmdline
> 
> There is no filesystem that the kernel is aware of at that point in time.
> 
> You're being misled :).
> 
> Here, in the list of parameters, there is confirmation:
> 
> > In addition, the following text indicates that the option:
> > ```
> > BOOT    Is a boot loader parameter.
> > ```
> > 
> > 
> > Parameters denoted with BOOT are actually interpreted by the boot loader, and have no meaning to the kernel directly. Do not modify the syntax of boot loader parameters without extreme need or coordination with The Linux/x86 Boot Protocol.
>

Interesting, thanks for explaining!
