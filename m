From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: module fod wants different hashes
Date: Tue, 13 Dec 2022 04:51:29 +0000
Message-ID: <205842.c1347745086@nixpkgs.nixlore.dev>
In-Reply-To: <205842@nixpkgs.nixlore.dev>
References: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842#issuecomment-1347745086
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure what to say, but my linux ci system reliably reproduces the other hash: (see the description for system details, it is a different version of nix and single user)
```
error: hash mismatch in fixed-output derivation '/nix/store/x8h0n3h3brcxagd0yg4b7fh1afz0x7g4-paas-k8s-controller-latest-go-modules.drv':
            specified: sha256-ibK7FgXNMPZa+F/Um2lG9pjaxoOMaJ6H5/qsVtoLgqM=
               got:    sha256-GUmClldvOyqEiTl8yp3ERFDJ8BP/mDkIABmpwdkVLlg=
```

is there additional debugging information I can provide or do?
