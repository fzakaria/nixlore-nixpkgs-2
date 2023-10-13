From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kubo: various improvements
Date: Fri, 13 Oct 2023 22:13:14 +0000
Message-ID: <259792.r1677462288@nixpkgs.nixlore.dev>
In-Reply-To: <259792@nixpkgs.nixlore.dev>
References: <259792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259792#pullrequestreview-1677462288
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, testes passed

```
(finished: must succeed: echo fnord2 | ipfs --api /unix/run/ipfs.sock add --quieter, in 0.27 seconds)
machine: must succeed: ipfs --api /unix/run/ipfs.sock cat /ipfs/QmfNnecR7tB17fa4tjY9V2dDVwsanVnJPws3HoEM9W2wjC | grep fnord2
(finished: must succeed: ipfs --api /unix/run/ipfs.sock cat /ipfs/QmfNnecR7tB17fa4tjY9V2dDVwsanVnJPws3HoEM9W2wjC | grep fnord2, in 0.03 seconds)
(finished: subtest: Unix domain socket activation, in 0.30 seconds)
subtest: Setting dataDir works properly with the hardened systemd unit
machine: must succeed: test -e /mnt/ipfs/config
(finished: must succeed: test -e /mnt/ipfs/config, in 0.01 seconds)
machine: must succeed: test ! -e /var/lib/ipfs/
(finished: must succeed: test ! -e /var/lib/ipfs/, in 0.01 seconds)
(finished: subtest: Setting dataDir works properly with the hardened systemd unit, in 0.02 seconds)
(finished: run the VM test script, in 7.58 seconds)
test script finished in 7.61s
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/mlzs555x59i8vk160d2yr683mwcacscc-python3-3.11.5/bin/python3.11)
(finished: cleanup, in 0.05 seconds)
kill vlan (pid 7)
machine # [    7.442108] dhcpcd[715]: eth0: soliciting an IPv6 router
(finished: waiting for unit ipfs.service, in 1.08 seconds)
machine: must succeed: cat /ipfs/bafkreicbm44dpehhqjlks5qhenokyh34lkug5ugoyjhorcgqvoftkcbokq | grep fnord3
(finished: must succeed: cat /ipfs/bafkreicbm44dpehhqjlks5qhenokyh34lkug5ugoyjhorcgqvoftkcbokq | grep fnord3, in 0.01 seconds)
(finished: subtest: Unmounting of /ipns and /ipfs, in 1.13 seconds)
(finished: run the VM test script, in 7.98 seconds)
test script finished in 8.01s
cleanup
kill machine (pid 8)
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
