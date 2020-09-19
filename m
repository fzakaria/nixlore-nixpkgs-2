From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra: aarch64 builds aborting due to host key errors
Date: Sat, 19 Sep 2020 14:16:54 +0000
Message-ID: <98281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98281
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of tasks seem to be randomly aborting, for instance [linux](https://hydra.nixos.org/build/127438979). It seems like there is an issue with the build host. Hydra is reporting the builds as aborted with the following status.
```
Aborted: [31;1merror:[0m[34;1m --- Error --- hydra-queue-runner[0m cannot connect to
‘[33;1mroot@25a2e327.packethost.net[0m’: [33;1mHost key verification failed.[0m
```
The actual build logs don't seem to indicate a failure, so the actual derivation seems to be build normally sometimes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98281
