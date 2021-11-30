From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-21.05] qemu, runInLinuxVM: fix KVM availability check
Date: Tue, 30 Nov 2021 15:55:52 +0000
Message-ID: <148029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148029
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports #125948 to `release-21.05` since the label-triggered automatic process for that failed.

I removed the change from `-cpu max` to `-cpu qemu64` (aaecb3b239df058363d3dcdcf3f92f7b8d4e2b9f) here since 21.05 has qemu 6.0. and not the 6.1 release, which needs that workaround.

I'm assuming `21.05` should still get the other changes, please just close this PR if not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148029
base-commit: 69caefdbc691850f37148ca0dd16dfd649d66fd9
