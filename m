From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 22:58:04 +0000
Message-ID: <144197.c958344851@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958344851
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This failure is unrelated to the Nix 2.4 bump, correct? It should probably come in a separate PR?
> 
> I can build `nix-du` fine on master, so it seems related to the bump.
> 
> However, I think we could either mark `nix-du` as broken on Darwin or just set `nix = nix_2_3` for now and leave the bump to a separate PR. I think @symphorien will probably need to prepare a new release first.

Done :)
