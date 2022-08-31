From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale not found at init
Date: Wed, 31 Aug 2022 15:09:27 +0000
Message-ID: <188998.c1233066265@nixpkgs.nixlore.dev>
In-Reply-To: <188998@nixpkgs.nixlore.dev>
References: <188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188998#issuecomment-1233066265
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this for the first time today:

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.4, NixOS, 22.11 (Raccoon), 22.11.20220828.a63021a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(sam): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I think it started when I updated inputs yesterday: https://github.com/samhh/dotfiles/commit/186180c96bd7d9c64b3da5d3105454702e13b9b1
