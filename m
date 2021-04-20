From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Tue, 20 Apr 2021 19:43:58 +0000
Message-ID: <105651.c823552831@nixpkgs.nixlore.dev>
In-Reply-To: <105651@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#issuecomment-823552831
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should I also add a useQemu flag?
> 
> I think that is a good idea because qemu is quite big.

In that case we'll also need an extra config flag in the virtualisation.lxd module.
Also... lxd would have to be built twice by Hydra to provide both configurations.
