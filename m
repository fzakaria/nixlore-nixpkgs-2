From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 23 Aug 2020 11:57:06 +0000
Message-ID: <94858.c678765200@nixpkgs.nixlore.dev>
In-Reply-To: <94858@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#issuecomment-678765200
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also worked for me on the second try:

```
% nix-build nixos/tests/virtualbox.nix --arg useKvmNestedVirt true --arg use64bitGuest true
/nix/store/fr2hmzn4dccyfbmk1nq7anxymikpb109-vm-test-run-virtualbox-headless
/nix/store/cswc29ihiv1q2ivn1a0zz0slc1pxffhb-vm-test-run-virtualbox-host-usb-permissions
/nix/store/998fp42hqbglb6lqdhj9dh8aq9qpnsp6-vm-test-run-virtualbox-net-hostonlyif
/nix/store/87v9ib4lxbq94xx7ap4c80hq15ipxhca-vm-test-run-virtualbox-simple-cli
/nix/store/qq1mp1m1h9hjdj7dzc01xkqpliqbgwwp-vm-test-run-virtualbox-simple-gui
/nix/store/32r5j94y6jdi0vcj286jcnpxfb7ydvca-vm-test-run-virtualbox-systemd-detect-virt
```
