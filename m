From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.9 doesn't detect libraries installed using withPackages
Date: Sat, 02 Oct 2021 11:49:35 +0000
Message-ID: <140174.c932738589@nixpkgs.nixlore.dev>
In-Reply-To: <140174@nixpkgs.nixlore.dev>
References: <140174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140174#issuecomment-932738589
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I changed to `nixos-unstable` instead of `nixpkgs`. It successfully finds library.
```text
[alice@applePrincess:/tmp/example]$ nix-shell --pure
this derivation will be built:
  /nix/store/2db93faj9kq05qgbabbpwzy67hrwlrrk-python3-3.9.6-env.drv
these 17 paths will be fetched (17.43 MiB download, 102.87 MiB unpacked):
  /nix/store/202rlzl358ddalkrj2b1alg61fiq8qza-python3.9-soupsieve-2.2.1
  /nix/store/6mc1s28skd4849zjf2vx04zmm1qhnl4h-c-blosc-1.21.0
  /nix/store/88qpsgnbw234n7y1ap23n5bp891pl33d-python3.9-greenlet-1.1.1
  /nix/store/ai7zznhm4k18c4b5h272zyz7cvfn9524-hdf5-1.10.6
  /nix/store/cpva1bmw5d87ys57n9a5jyq17zp59vfk-python3.9-beautifulsoup4-4.10.0
  /nix/store/dzxhykjgiix9vph392rdvwwifpz2jf1i-python3.9-openpyxl-3.0.7
  /nix/store/k450nkqycvciyk1zrxgy0f90r5gnx32y-python3.9-xlrd-2.0.1
  /nix/store/m23ba8vj8gcalbysycg8c8j4ipb832xd-python3.9-jdcal-1.4.1
  /nix/store/p1jvp85li52pb619ip6lp3dydj1b6xa3-python3.9-Bottleneck-1.3.2
  /nix/store/pa71l35mzcbb70ah6amvgzr2rna7c8yc-python3.9-xlwt-1.3.0
  /nix/store/racqgc8pf0fzgkizi4bn8z12kh9nndnb-python3.9-SQLAlchemy-1.4.23
  /nix/store/rkm6cirv5liqxwnnwjjd9vmi9hayf188-python3.9-pandas-1.3.2
  /nix/store/s28ynd51brcrdl8qifxsj7abym0iacpj-python3.9-numexpr-2.7.3
  /nix/store/s66b6fsqwhyf35cv1nir13y7zr2qdxbq-python3.9-webencodings-0.5.1
  /nix/store/sij9ii7nqa3rg2whm055zj38rbigd74q-python3.9-et_xmlfile-1.0.1
  /nix/store/v4i0r3kwyx8calh4sfn014qwwbiq7f6a-python3.9-html5lib-1.1
  /nix/store/y3fib1rrbr1sfda3szynavnwjcr51kc1-python3.9-tables-3.6.1
copying path '/nix/store/6mc1s28skd4849zjf2vx04zmm1qhnl4h-c-blosc-1.21.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p1jvp85li52pb619ip6lp3dydj1b6xa3-python3.9-Bottleneck-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sij9ii7nqa3rg2whm055zj38rbigd74q-python3.9-et_xmlfile-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/88qpsgnbw234n7y1ap23n5bp891pl33d-python3.9-greenlet-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/m23ba8vj8gcalbysycg8c8j4ipb832xd-python3.9-jdcal-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s28ynd51brcrdl8qifxsj7abym0iacpj-python3.9-numexpr-2.7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/202rlzl358ddalkrj2b1alg61fiq8qza-python3.9-soupsieve-2.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s66b6fsqwhyf35cv1nir13y7zr2qdxbq-python3.9-webencodings-0.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k450nkqycvciyk1zrxgy0f90r5gnx32y-python3.9-xlrd-2.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pa71l35mzcbb70ah6amvgzr2rna7c8yc-python3.9-xlwt-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ai7zznhm4k18c4b5h272zyz7cvfn9524-hdf5-1.10.6' from 'https://cache.nixos.org'...
copying path '/nix/store/v4i0r3kwyx8calh4sfn014qwwbiq7f6a-python3.9-html5lib-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/racqgc8pf0fzgkizi4bn8z12kh9nndnb-python3.9-SQLAlchemy-1.4.23' from 'https://cache.nixos.org'...
copying path '/nix/store/cpva1bmw5d87ys57n9a5jyq17zp59vfk-python3.9-beautifulsoup4-4.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dzxhykjgiix9vph392rdvwwifpz2jf1i-python3.9-openpyxl-3.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/y3fib1rrbr1sfda3szynavnwjcr51kc1-python3.9-tables-3.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rkm6cirv5liqxwnnwjjd9vmi9hayf188-python3.9-pandas-1.3.2' from 'https://cache.nixos.org'...
building '/nix/store/2db93faj9kq05qgbabbpwzy67hrwlrrk-python3-3.9.6-env.drv'...
warning: creating dangling symlink `/nix/store/fr06mfcxnpg6mwlr6mb705zdzdqvr5pw-python3-3.9.6-env//include/python3.9/python3.9m' -> `/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/include/python3.9/python3.9m' -> `../python3.9m'
created 435 symlinks in user environment

[nix-shell:/tmp/example]$ python3
Python 3.9.6 (default, Jun 28 2021, 08:57:49) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import requests
>>> 
```

nix-info result:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.7, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"nixos-20.09.4404.a13824fe5e3, nixos-unstable-21.11pre319562.c21ba4f7bb4"`
 - channels(alice): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
