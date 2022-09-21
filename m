From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc can't load libbotan-2.so.19
Date: Wed, 21 Sep 2022 12:25:12 +0000
Message-ID: <192226.c1253634489@nixpkgs.nixlore.dev>
In-Reply-To: <192226@nixpkgs.nixlore.dev>
References: <192226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192226#issuecomment-1253634489
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a different error with #188104 :thinking: 

```
kill vlan (pid 5)
error: builder for '/nix/store/5dkgxpj719gcwkxpk8wqf1y7sby7bz3f-vm-test-run-keepassxc.drv' failed with exit code 1;
       last 10 log lines:
       > machine # [   38.389177] traps: .keepassxc-wrap[1019] trap int3 ip:7fe78c1b719f sp:7ffe8e7880d0 error:0 in libglib-2.0.so.0.7200.3[7fe78c179000+8c000]
       > (finished: must succeed: sleep 5, in 5.08 seconds)
       > machine: must succeed: ps -e | grep keepassxc
       > machine: output:
       > Test "Can open existing database" failed with error: "command `ps -e | grep keepassxc` failed (exit code 1)"
       > cleanup
       > kill machine (pid 6)
       > machine # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/bin/python3.10)
       > (finished: cleanup, in 0.04 seconds)
       > kill vlan (pid 5)
       For full logs, run 'nix log /nix/store/5dkgxpj719gcwkxpk8wqf1y7sby7bz3f-vm-test-run-keepassxc.drv'.
```
