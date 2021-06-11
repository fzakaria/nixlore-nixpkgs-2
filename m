From: "birlorg" <birlorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python3 is different than nix-env -iA nixpkgs.python3
Date: Fri, 11 Jun 2021 03:58:18 +0000
Message-ID: <126036.c859245026@nixpkgs.nixlore.dev>
In-Reply-To: <126036@nixpkgs.nixlore.dev>
References: <126036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126036#issuecomment-859245026
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing that can be done here. This is `nix-env` behavior and the advice is to never use `nix-env -i`.

The manual still teaches `nix-env -i` the stable manual here: https://nixos.org/manual/nix/stable/

from the manual: 
```
You can install a package using nix-env -i. For instance, 
`$ nix-env -i subversion`
 will install the package called subversion (which is, of course, the Subversion version management system).
 ```

So we should probably fix that.  I don't know where the manual sources are or the replacement for `nix-env -i`
