From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Tue, 10 May 2022 03:53:42 +0000
Message-ID: <172009.c1121869179@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#issuecomment-1121869179
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > https://github.com/NixOS/nixpkgs/blob/3c5ae9be1f18c790ea890ef8decbd0946c0b4c04/nixos/modules/services/databases/mongodb.nix#L34
> > > 
> > > https://search.nixos.org/options?channel=21.11&show=system.stateVersion&from=0&size=50&sort=relevance&type=packages&query=stateversion
> > > Should probably be added to the module
> > 
> > 
> > You mean a little if to check if state version is >= 22.05 we get mongodb else we get mongodb-3_6?
> 
> Yeah so then there's no silent (multiversion) upgrade, instead they'll see the insecure warning

Done, based on MySQL and Postgres modules, will check how to test it locally now (or rely on of ofborg output if faster).
