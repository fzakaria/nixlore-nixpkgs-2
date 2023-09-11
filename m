From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4143 -> 4152; sublime4-dev: 4150 -> 4155
Date: Mon, 11 Sep 2023 22:31:28 +0000
Message-ID: <254560.c1714672224@nixpkgs.nixlore.dev>
In-Reply-To: <254560@nixpkgs.nixlore.dev>
References: <254560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254560#issuecomment-1714672224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A sublime4-dev
these 2 derivations will be built:
  /nix/store/m2xz17z1nd6xb6615kwpgg2j6am6wgaw-sublimetext4-bin-4155.drv
  /nix/store/bfh5cdrzml5fzlvs1hpy6k48099ra6my-sublimetext4-4155.drv
building '/nix/store/m2xz17z1nd6xb6615kwpgg2j6am6wgaw-sublimetext4-bin-4155.drv'...
unpacking sources
unpacking source archive /nix/store/j1g5928b345kjp5rajknddqsazi3mbgd-sublime_text_build_4155_x64.tar.xz
source root is sublime_text
setting SOURCE_DATE_EPOCH to timestamp 1692845015 of file sublime_text/sublime_text.desktop
patching sources
substituteStream(): WARNING: pattern '["/bin/bash"' doesn't match anything in file 'exec.py'
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
patchelf: getting info about 'crash_reporter': No such file or directory
```

**Edit:** looks like it has been renamed to crash handler.
