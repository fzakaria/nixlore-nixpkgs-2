From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Sun, 20 Aug 2023 16:40:01 +0000
Message-ID: <250382.c1685326663@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-1685326663
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying with sandbox=true, does fail I guess if bash is not present : 
```bash
debian11:~$ nix-channel --update
unpacking channels...
while setting up the build environment: executing '/bin/bash': No such file or directory
builder for '/nix/store/c35hpqm9y66k75drlin48z16j6ljslyd-nixpkgs-23.11pre516257.3476a1047858.drv' failed with exit code 1
error: build of '/nix/store/c35hpqm9y66k75drlin48z16j6ljslyd-nixpkgs-23.11pre516257.3476a1047858.drv' failed
error: program '/usr/bin/nix-env' failed with exit code 100
```
