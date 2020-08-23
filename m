From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 23 Aug 2020 11:35:21 +0000
Message-ID: <94858.c678763117@nixpkgs.nixlore.dev>
In-Reply-To: <94858@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#issuecomment-678763117
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me on the second try. On the first one of the tests hung on shutting down the VM. (This also happened to me for the Perl tests IIRC).

```
% nix-build -A nixosTests.virtualbox
/nix/store/z1gb3scy4hh1fbpkk57v0qhqkabk8nnm-vm-test-run-virtualbox-headless
/nix/store/xmrjijnz7f0j4d8511w0m384gkhakp5j-vm-test-run-virtualbox-host-usb-permissions
/nix/store/1mppl36a05i5w9yz1b2jypj9ksm3ir4i-vm-test-run-virtualbox-net-hostonlyif
/nix/store/qvsj04n44i8cjj78wihavgw8vin4ikcv-vm-test-run-virtualbox-simple-cli
/nix/store/0dwrmq6zjkrgmj5wvzswm7lvv5jy2wia-vm-test-run-virtualbox-simple-gui
/nix/store/ahqy6n0lhbjhaf28hxx8x76s1bqbdbgf-vm-test-run-virtualbox-systemd-detect-virt
```
