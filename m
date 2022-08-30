From: "mixedCase" <mixedCase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale not found at init
Date: Tue, 30 Aug 2022 18:53:50 +0000
Message-ID: <188998.c1232040872@nixpkgs.nixlore.dev>
In-Reply-To: <188998@nixpkgs.nixlore.dev>
References: <188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188998#issuecomment-1232040872
X-GitHub-Login: mixedCase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reproduced here:

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.4, NixOS, 22.11 (Raccoon), 22.11.20220828.a63021a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(mixedcase): `""`
 - nixpkgs: `/nix/store/5f83a60c6lcxfzdh7yg3ifmk150dkqb2-source`
```
