From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Fri, 15 Apr 2022 15:57:18 +0000
Message-ID: <168480.c1100194693@nixpkgs.nixlore.dev>
In-Reply-To: <168480@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#issuecomment-1100194693
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[…]
(finished: must succeed: ipfs --api /unix/run/ipfs.sock cat /ipfs/QmfNnecR7tB17fa4tjY9V2dDVwsanVnJPws3HoEM9W2wjC | grep fnord2, in 0.17 seconds)
machine: must succeed: test -e /mnt/ipfs/config
(finished: must succeed: test -e /mnt/ipfs/config, in 0.02 seconds)
machine: must succeed: test ! -e /var/lib/ipfs/
(finished: must succeed: test ! -e /var/lib/ipfs/, in 0.02 seconds)
(finished: run the VM test script, in 42.02 seconds)
test script finished in 42.09s
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/bvzpppawf2naqv3qhxqv66jxaq3iaxyj-python3-3.9.11/bin/python3.9)
(finished: cleanup, in 0.02 seconds)
kill vlan (pid 7)
/nix/store/ciff928nb15cnj17jhlhbk5klnpgb08r-vm-test-run-ipfs
```
so `ipfs` is fine, but `ipfs-migrator-all-fs-repo-migrations` is apparently still broken.
