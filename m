From: "choco" <choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-core fails tests on darwin
Date: Fri, 18 Mar 2022 10:44:48 +0000
Message-ID: <163535.c1072289339@nixpkgs.nixlore.dev>
In-Reply-To: <163535@nixpkgs.nixlore.dev>
References: <163535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163535#issuecomment-1072289339
X-GitHub-Login: choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fails on `aarch64-darwin`, encountered this when trying to install `azure-cli`
 ### Steps to reproduce
 ```nix shell nixpkgs#azure-cli```
### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre332842.8afc4e54366"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
