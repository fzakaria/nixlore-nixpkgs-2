From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: 0.11.1 -> 0.11.2
Date: Sat, 26 Feb 2022 12:56:17 +0000
Message-ID: <161415.r894405440@nixpkgs.nixlore.dev>
In-Reply-To: <161415@nixpkgs.nixlore.dev>
References: <161415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161415#pullrequestreview-894405440
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161415` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-vault
- libsForQt514.plasma-vault

  2 packages built:

- cryfs
- libsForQt5.plasma-vault (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)

---
```session
$ ./results/cryfs/bin/cryfs --version
CryFS Version 0.11.2

$ ./results/cryfs/bin/cryfs --show-ciphers
CryFS Version 0.11.2

xchacha20-poly1305
aes-256-gcm
aes-256-cfb
aes-128-gcm
aes-128-cfb
twofish-256-gcm
twofish-256-cfb
twofish-128-gcm
twofish-128-cfb
serpent-256-gcm
serpent-256-cfb
serpent-128-gcm
serpent-128-cfb
cast-256-gcm
cast-256-cfb
mars-448-gcm
mars-448-cfb
mars-256-gcm
mars-256-cfb
mars-128-gcm
mars-128-cfb
```
