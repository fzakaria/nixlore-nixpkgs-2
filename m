From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin: can't install, depends on outdated openssl version
Date: Tue, 21 Dec 2021 14:57:47 +0000
Message-ID: <150842.c998846375@nixpkgs.nixlore.dev>
In-Reply-To: <150842@nixpkgs.nixlore.dev>
References: <150842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150842#issuecomment-998846375
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar , @wmertens  do you have any ideas why pgadmin build is using `openssl-1.0.2u` when default openssl version specified in `https://raw.githubusercontent.com/NixOS/nixpkgs/nixos-21.11/pkgs/top-level/all-packages.nix` is version `openssl_1_1` ?

```
  openssl = openssl_1_1;

  inherit (callPackages ../development/libraries/openssl { })
    openssl_1_0_2
    openssl_1_1
    openssl_3_0;
```
