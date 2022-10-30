From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 22.2.4
Date: Sun, 30 Oct 2022 20:25:21 +0000
Message-ID: <198222.c1296343793@nixpkgs.nixlore.dev>
In-Reply-To: <198222@nixpkgs.nixlore.dev>
References: <198222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198222#issuecomment-1296343793
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got an error while building locally:
```
buildPhase completed in 19 minutes 50 seconds
installing
error: hash mismatch in fixed-output derivation '/nix/store/i80k2jvzzjxyvl5aj14r80zz91csjy22-dbeaver-22.2.3-maven-deps.drv':
         specified: sha256-4O8Tc3OhrHOtMpAOkvj75OwsVvw+OrOtnQOqks7nO3o=
            got:    sha256-VJ6NtWJ/6ucsoWz3ek8MtgU5wuyFlynK1tbD+M4jVPc=
error: 1 dependencies of derivation '/nix/store/cz5br2gd27fbbvzn3f6cysgfx9jamwz4-dbeaver-22.2.3.drv' failed to build
``` 

Maybe there's a dependency with a range?!
