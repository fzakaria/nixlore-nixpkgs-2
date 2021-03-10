From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 3.0.2 -> 3.0.4
Date: Wed, 10 Mar 2021 06:30:31 +0000
Message-ID: <115676.r608368172@nixpkgs.nixlore.dev>
In-Reply-To: <115676@nixpkgs.nixlore.dev>
References: <115676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115676#pullrequestreview-608368172
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115676#issuecomment-794958465)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115676]$ ./results/testssl/bin/testssl.sh nixos.org:443

No engine or GOST support via engine with your /nix/store/iy7bp5wbmz6ixr9sfn3gcv0a2v2vqxmi-openssl-1.1.1j-bin/bin/openssl

###########################################################
    testssl.sh       3.0.4 from https://testssl.sh/

      This program is free software. Distribution and
             modification under GPLv2 permitted.
      USAGE w/o ANY WARRANTY. USE IT AT YOUR OWN RISK!

       Please file bugs @ https://testssl.sh/bugs/

###########################################################

 Using "OpenSSL 1.1.1j  16 Feb 2021" [~80 ciphers]
 on nixos-builder002:/nix/store/iy7bp5wbmz6ixr9sfn3gcv0a2v2vqxmi-openssl-1.1.1j-bin/bin/openssl
 (built: "Feb 16 15:24:01 2021", platform: "linux-x86_64")


Testing all IPv4 addresses (port 443): 159.65.118.56 18.159.128.50
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
