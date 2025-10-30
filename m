From: "l-monnier" <l-monnier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cnsetuputil2 in canon-cups-ufr2 can't find /usr/share/cnsetuputil2/cnsetuputil.ui
Date: Thu, 30 Oct 2025 20:49:03 +0000
Message-ID: <156089.c3470127829@nixpkgs.nixlore.dev>
In-Reply-To: <156089@nixpkgs.nixlore.dev>
References: <156089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156089#issuecomment-3470127829
X-GitHub-Login: l-monnier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed the package today and got the exact same issue:

`nix-shell -p nix-info --run "nix-info -m"` output:

```shell
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.811621.c8aa8cc00a5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/9iswvhwdhwri7ng3qrqjy5ppw710gpd4-nixos-25.05/nixos`
```
