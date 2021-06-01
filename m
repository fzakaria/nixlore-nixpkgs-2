From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.05] kbd: patch paths to decompressors
Date: Tue, 01 Jun 2021 00:24:25 +0000
Message-ID: <125143.c851727442@nixpkgs.nixlore.dev>
In-Reply-To: <125143@nixpkgs.nixlore.dev>
References: <125143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125143#issuecomment-851727442
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125143` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kbd

Also ran keymap test.
```
[nix-shell:~/.cache/nixpkgs-review/pr-125143/nixpkgs]$ nix-build -A nixosTests.keymap
/nix/store/17nnacp1yd1i2aad4nh6wfpcjs06xycw-vm-test-run-keymap-azerty
/nix/store/kgyg59bi0g32pv9im92r9i3imh9r175a-vm-test-run-keymap-bone
/nix/store/cmid5k3xdsmblk6d6jy2z40nci8z2bwx-vm-test-run-keymap-colemak
/nix/store/1b4as86bb4znz5ylvagg8whv3rdnkakd-vm-test-run-keymap-dvorak
/nix/store/971r46rzw06haxks7krgabvsfff4gdnl-vm-test-run-keymap-dvorak-programmer
/nix/store/a0plqa4ml2wxbj8pa0iygbq4vynb69h2-vm-test-run-keymap-neo
/nix/store/v4zhk51nnmyhpnhcp6dl4dk57v2w50hf-vm-test-run-keymap-qwertz
```
