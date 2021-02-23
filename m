From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.6.0 -> 4.7.0
Date: Tue, 23 Feb 2021 21:33:09 +0000
Message-ID: <114172.c784527635@nixpkgs.nixlore.dev>
In-Reply-To: <114172@nixpkgs.nixlore.dev>
References: <114172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114172#issuecomment-784527635
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114172` at 6f86230d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wolfssl <https://gist.github.com/4df4310f63d84578f99f311516a98fb3>

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/libraries/wolfssl/default.nix:15:3:
```
   |
15 |   configureFlags = [ "--enable-all --enable-pkcs11 --enable-tls13 --enable-base64encode" ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/wolfssl/default.nix:44:5:
```
   |
44 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 114172` at 6f86230d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wolfssl <https://gist.github.com/9e54a5e136c2fc397d830e4e13f1c673>

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/libraries/wolfssl/default.nix:15:3:
```
   |
15 |   configureFlags = [ "--enable-all --enable-pkcs11 --enable-tls13 --enable-base64encode" ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/wolfssl/default.nix:44:5:
```
   |
44 |     license = lib.licenses.gpl2;
   |     ^
```
