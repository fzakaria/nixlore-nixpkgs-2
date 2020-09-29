From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Tue, 29 Sep 2020 08:14:37 +0000
Message-ID: <99043.c700529887@nixpkgs.nixlore.dev>
In-Reply-To: <99043@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#issuecomment-700529887
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit 
> * Update http://libvirt.org/ to https://libvirt.org/ 

Done

> and git://libvirt.org/libvirt.git to https://gitlab.com/libvirt/libvirt.git.

The official repo [seems to be](https://libvirt.org/downloads.html#git) `https://libvirt.org/git/libvirt.git` so I changed it to that.

> * See if it works with NIX_CFLAGS_COMPILE = "-fno-stack-protector"; removed.

I removed it and can confirm it builds without it (I did test this on master and not on staging).

> * "--with-runstatedir=/run" # TODO: remove when autoconf 1.70 is released should say 2.70.

Done.

> * See #85562

Thanks for the reference.
