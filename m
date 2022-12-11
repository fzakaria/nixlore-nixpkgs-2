From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Sun, 11 Dec 2022 23:22:44 +0000
Message-ID: <204023.c1345687554@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1345687554
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > So nobody has an argument for this special treatment?
> > 
> > What do you mean? I did argue above.
> 
> You argued for resholve as a build time dependency, but there's currently no indication that's the only way resholve is supposed to be used.

IMO `resholve.mkDerivation` is the only real use of resholve, while the derivation itself is mostly used for debugging purposes. However @abathur may have more information about it.

If you feel really strong about it, we probably can remove the exposure of the derivation in `all-packages.nix`. This should take care of the issue.
