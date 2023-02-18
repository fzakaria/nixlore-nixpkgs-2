From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy 2: custom plugins support
Date: Sat, 18 Feb 2023 10:59:18 +0000
Message-ID: <89268.c1435642986@nixpkgs.nixlore.dev>
In-Reply-To: <89268@nixpkgs.nixlore.dev>
References: <89268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89268#issuecomment-1435642986
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diamondburned I'm wondering if you have any issue on 22.11? I got this error after upgrading from 22.05, same with fresh 22.11.

```
building Nix...
building the system configuration...
these 6 derivations will be built:
  /nix/store/03fkqq2w1dh414vvwwj3g3387m4hcn5s-caddy-2.5.1-go-modules.drv
  /nix/store/axb34yik46f4r7jn7nc2prfil756995n-caddy-2.5.1.drv
  /nix/store/61i1rx8hyma0vk6vs1727kb0kwq8j7dl-unit-caddyServices.service.drv
...
copying path '/nix/store/krcc44294g624jah0vf778czc4j3dxk5-source' from 'https://cache.nixos.org'...
...
building '/nix/store/03fkqq2w1dh414vvwwj3g3387m4hcn5s-caddy-2.5.1-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/krcc44294g624jah0vf778czc4j3dxk5-source
source root is source
patching sources
configuring
building
go: downloading github.com/caddyserver/certmagic v0.16.1
...
github.com/caddyserver/caddy/v2/cmd/caddy imports
        github.com/mholt/caddy-webdav: no required module provides package github.com/mholt/caddy-webdav; to add it:
        go get github.com/mholt/caddy-webdav
error: builder for '/nix/store/03fkqq2w1dh414vvwwj3g3387m4hcn5s-caddy-2.5.1-go-modules.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/axb34yik46f4r7jn7nc2prfil756995n-caddy-2.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/61i1rx8hyma0vk6vs1727kb0kwq8j7dl-unit-caddyServices.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qpmv6wij360bj4h421f15585k62y1i5w-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rpsbsnp5n17ppsgq4pskals2aair0x5h-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4pcisn7wf3m01znlg9x37r2zknimzfvs-nixos-system-nixos-22.11.2606.2fb7d749c08.drv' failed to build
```
