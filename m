From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: 4.11.1 -> 4.13
Date: Fri, 16 Dec 2022 13:11:32 +0000
Message-ID: <204621.c1354745016@nixpkgs.nixlore.dev>
In-Reply-To: <204621@nixpkgs.nixlore.dev>
References: <204621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204621#issuecomment-1354745016
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test working:
```
nix-build nixos/tests/shadow.nix
...
shadow: sending monitor command: sendkey ret
shadow: waiting for monitor prompt
(finished: waiting for monitor prompt, in 0.00 seconds)
(finished: sending monitor command: sendkey ret, in 0.00 seconds)
(finished: sending keys ‘logout
‘, in 0.07 seconds)
(finished: subtest: check alternate password hashes, in 8.90 seconds)
(finished: run the VM test script, in 49.16 seconds)
test script finished in 49.21s
cleanup
kill machine (pid 6)
shadow # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/53kzz0r94qiah77ah20x239w5v06gvg3-python3-3.10.9/bin/python3.10)
(finished: cleanup, in 0.12 seconds)
kill vlan (pid 5)
/nix/store/0gyfrl7apjqjs0pbdxylihwvmg0nrgkw-vm-test-run-shadow

```
