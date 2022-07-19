From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Tue, 19 Jul 2022 06:53:19 +0000
Message-ID: <168650.c1188669849@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1188669849
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > OMG, this somehow caused removal of the jobs on Hydra and noone's noticed for months?
> > 
> > Doesn't Hydra email the `meta.maintainers` of the removed packages when that happens?
> 
> Hydra hasn't emailed in years, AFAIK.

Oh my.  Why not?  Being notified of build failures seems like such a useful feature.

Also is there any way to mass-download the underlying data which are used to render [https://hydra.nixos.org/project/nixpkgs](https://hydra.nixos.org/project/nixpkgs)?  I would really like to be able to query these data from a shell prompt and with lower latency.
