From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: build poppler with NSS to enable PDF signing
Date: Tue, 27 Apr 2021 20:34:47 +0000
Message-ID: <120928.c827911619@nixpkgs.nixlore.dev>
In-Reply-To: <120928@nixpkgs.nixlore.dev>
References: <120928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120928#issuecomment-827911619
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the nss used by poppler then:

```console
$ nix path-info -rshS /nix/store/5a23cac6jfxw4wyrqrz5rs9mi03bd1zr-nss-3.63
/nix/store/40rrvq8lfx1j9sy3kvvdqvy55qslkjq8-libidn2-2.3.0        217.5K    1.8M
/nix/store/54kjgrvjl1w8pj8xvrzslxryggk6izi6-glibc-2.32-46         29.6M   31.4M
/nix/store/5a23cac6jfxw4wyrqrz5rs9mi03bd1zr-nss-3.63               3.7M   47.5M
/nix/store/5y0pjy4xy8vcricnaypf4bwpsimqhgms-libunistring-0.9.10    1.6M    1.6M
/nix/store/6z0x3527vkgybnhsw2f797dnp0sbf5lw-p11-kit-0.23.22        3.5M   36.3M
/nix/store/92l4x1wk8jr3jc6s0bs5a5prrwp3hk4w-sqlite-3.35.2          1.3M   32.9M
/nix/store/bbrsnfc405d698als7hafy67n20ghzin-libtasn1-4.16.0       92.2K   31.5M
/nix/store/ca9v5vjzfkcg220bcy77w807sjilkfvm-nspr-4.30            339.5K   31.7M
/nix/store/gdwlkdiyvp7a9hd36l44r3i64nk7vq2i-bash-4.4-p23           1.3M   32.7M
/nix/store/jv0xfr84djjkhwyxlq26vf68gid7xin4-libffi-3.3            55.4K   31.5M
/nix/store/nqshm0fz5ii45d5mnfsgijx2qf2ng2dk-zlib-1.2.11          121.4K   31.5M
/nix/store/www6jl96517r7pi07q7mjqggrv1lla37-gcc-10.2.0-lib         5.7M   37.1M

```
