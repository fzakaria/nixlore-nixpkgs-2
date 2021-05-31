From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbd: patch paths to decompressors
Date: Mon, 31 May 2021 19:51:29 +0000
Message-ID: <124971.c851653160@nixpkgs.nixlore.dev>
In-Reply-To: <124971@nixpkgs.nixlore.dev>
References: <124971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124971#issuecomment-851653160
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124971` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kbd

Also ran keymap test.
```
[nix-shell:~/.cache/nixpkgs-review/pr-124971-5/nixpkgs]$ nix-build -A nixosTests.keymap
/nix/store/yj12zd9yx3kmmhzwyq2vk5dcnjb0cyh2-vm-test-run-keymap-azerty
/nix/store/04bdncwh032idxwkp18k4qmmn7bb5gqa-vm-test-run-keymap-bone
/nix/store/smhjcj7vfm0kabzd9sxi9r5cq67ib04g-vm-test-run-keymap-colemak
/nix/store/grahxx5380bcc9xssai31q941r5qmyn6-vm-test-run-keymap-dvorak
/nix/store/3wd1clbnq938rhd7x02w72h1nhgq21dx-vm-test-run-keymap-dvorak-programmer
/nix/store/8hjvzmcl9nqikqb27zsnjzbs5jwnwm9l-vm-test-run-keymap-neo
/nix/store/mi837iilxjiqx6af6d38cmz25xrlwfch-vm-test-run-keymap-qwertz
```
