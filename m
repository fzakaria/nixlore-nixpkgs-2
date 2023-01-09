From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: deprecate toplevel {build,host,target}Platform
Date: Mon, 09 Jan 2023 19:17:09 +0000
Message-ID: <209816.c1376157114@nixpkgs.nixlore.dev>
In-Reply-To: <209816@nixpkgs.nixlore.dev>
References: <209816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209816#issuecomment-1376157114
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 seemingly minor changes in packages. Should be OK:
> 
> ```
> $ ./maintainers/scripts/rebuild-amount.sh --print HEAD~2
> Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
>       2 x86_64-linux
> 
> nixos-install-tools.x86_64-linux                                                                                 /nix/store/kb47yl7zbj569dvxmnwrwaribznix5nb-nixos-install-tools-23.05pre-git
> tests.nixos-functions.nixos-test.x86_64-linux                                                                    /nix/store/hvsjj6843vj6dl4l218g0b2liid8ck3d-nixos-system-nixos-test
> ```

thats because nixos-install-tools depends on the nixpkgs revision https://github.com/NixOS/nixpkgs/blob/b326f62dcf5713f1d10b4c03da36dfa06ee7a72d/nixos/modules/installer/tools/tools.nix#L58
