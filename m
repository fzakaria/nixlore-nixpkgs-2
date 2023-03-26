From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 17:44:17 +0000
Message-ID: <223085.c1484169284@nixpkgs.nixlore.dev>
In-Reply-To: <223085@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#issuecomment-1484169284
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error occurs in the test for a long time, and I don't know how to fix it.
```
       > webserver #                                  Dload  Upload   Total   Spent    Left  Speed
       > webserver #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > (finished: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html, in 0.03 seconds)
       > Test "check ETag if serving Nix store paths" failed with error: ""
       > cleanup
       > kill machine (pid 8)
       > webserver # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/bin/python3.10)
       > (finished: cleanup, in 0.04 seconds)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/cp2rlj5g6p7dgl53qvkay1qsa76lz4my-vm-test-run-nginx.drv'.
```
