From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Relax syscall filter after go upgrade; add acme to tested set
Date: Mon, 24 Oct 2022 21:12:26 +0000
Message-ID: <197544.c1289623499@nixpkgs.nixlore.dev>
In-Reply-To: <197544@nixpkgs.nixlore.dev>
References: <197544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197544#issuecomment-1289623499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests.acme is failing on x86_64-linux

```
(finished: must succeed: /run/current-system/specialisation/http01lego/bin/switch-to-configuration test, in 1.92 seconds)
webserver: waiting for unit acme-finished-http.example.test.target
Test "Can request certificate with Lego's built in web server" failed with error: "unit "acme-finished-http.example.test.target" is inactive and there are no pending jobs"
cleanup
kill machine (pid 8)
acme # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/bin/python3.10)
kill machine (pid 19)
client # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/bin/python3.10)
kill machine (pid 30)
dnsserver # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/bin/python3.10)
kill machine (pid 41)
webserver # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/bin/python3.10)
(finished: cleanup, in 0.05 seconds)
kill vlan (pid 7)
error: builder for '/nix/store/pq767j6a5c9m72x7b93b9y496c4d3b1v-vm-test-run-acme.drv' failed with exit code 1;
```
