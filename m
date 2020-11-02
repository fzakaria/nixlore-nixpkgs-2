From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.networking.scripted.macvlan.x86_64-linux fails, blocking the channels
Date: Mon, 02 Nov 2020 13:13:42 +0000
Message-ID: <102482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.scripted.macvlan.x86_64-linux fails.

**To Reproduce**

```sh
nix build -f. -L nixosTests.networking.scripted.macvlan
```

It will not fail immediately, but it will eventually, and it should not take long at all (see e.g for a [successful test](https://nix-cache.s3.amazonaws.com/log/m4si4pbh2kq2g5m7qndxyxh2br2nk7l4-vm-test-run-MACVLAN-Networking-Scripted.drv)).

**Additional context**

Couldn't find an interesting commit in the git log since the last successful test:

https://hydra.nixos.org/api/scmdiff?rev2=4e57249fc365bd8b0e319e1dbcf47f5efb8b9395&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&rev1=800ebd4561d6d4470fc53b51766fb1a600b65488&type=git

**Notify maintainers**

@flokli ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102482
