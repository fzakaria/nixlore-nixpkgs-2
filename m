From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Tue, 28 Jun 2022 15:30:27 +0000
Message-ID: <175875.c1168875235@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1168875235
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced the same issue with `python3.10-pyopenssl-22.0.0` 😞 
```zsh
$ ~ nix-env --upgrade -A nixpkgs.awscli2
error: Package ‘python3.10-pyopenssl-22.0.0’ in /nix/store/gkxrhk0j0sivbd1v5mpqhwan7p1n38z8-nixpkgs-22.11pre388332.819e4d63fc7/nixpkgs/pkgs/development/python-modules/pyopenssl/default.nix:73 is marked as broken, refusing to evaluate.
```
```zsh
$ ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(vl): `"darwin"`
 - channels(root): `"nixpkgs-22.11pre388332.819e4d63fc7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
