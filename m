From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Fri, 21 Aug 2020 10:29:48 +0000
Message-ID: <95656.c678201076@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-678201076
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at build time, yes it is.
> 
> instead of trying to make nix aware of your script, why don you make your script aware of nix?
> 
> ```
> #!/usr/bin/env nix-shell
> #!nix-shell -i bash -p bash wget curl
> 
> # the rest of t he script
> ```
> 
> you can also look at https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/nix-diff.sh

I'm changing the package script instead of just writing a script。So，  I want to know the underlying mechanism of 
“nixos-rebuild is unaware of a particular users home”.
