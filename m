From: "kohrar" <kohrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.8 with kernel 6.4.10
Date: Mon, 14 Aug 2023 19:08:52 +0000
Message-ID: <249138.c1677912824@nixpkgs.nixlore.dev>
In-Reply-To: <249138@nixpkgs.nixlore.dev>
References: <249138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249138#issuecomment-1677912824
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the same compile error when building but on kernel 6.1.43. I tried VirtualBox 7.0.8 and also the latest 7.0.10 with the same result as well.

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.05 (Stoat), 23.05.2613.011567f35433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
