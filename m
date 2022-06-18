From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xanmod-kernels: add TT variant as dev
Date: Sat, 18 Jun 2022 17:57:12 +0000
Message-ID: <178165.c1159524555@nixpkgs.nixlore.dev>
In-Reply-To: <178165@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165#issuecomment-1159524555
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > error: unused option: LRNG
> 
> I can't find this option in the CONFIG for the base stable or edge variants -- does this test pass for those variants?

Only for base stable, I think we should just outright remove it now since it's broken for the majority of the variants.
