From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: deprecate toplevel {build,host,target}Platform
Date: Mon, 09 Jan 2023 08:20:07 +0000
Message-ID: <209816.c1375253156@nixpkgs.nixlore.dev>
In-Reply-To: <209816@nixpkgs.nixlore.dev>
References: <209816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209816#issuecomment-1375253156
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 seemingly minor changes in packages. Should be OK:

```
$ ./maintainers/scripts/rebuild-amount.sh --print HEAD~2
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      2 x86_64-linux

nixos-install-tools.x86_64-linux                                                                                 /nix/store/kb47yl7zbj569dvxmnwrwaribznix5nb-nixos-install-tools-23.05pre-git
tests.nixos-functions.nixos-test.x86_64-linux                                                                    /nix/store/hvsjj6843vj6dl4l218g0b2liid8ck3d-nixos-system-nixos-test
```
