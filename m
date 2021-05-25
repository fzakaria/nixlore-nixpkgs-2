From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Tue, 25 May 2021 22:42:08 +0000
Message-ID: <124372.c848316215@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848316215
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rollback if you can with:
`sudo nix-env --list-generations --profile /nix/var/nix/profiles/system`
choose a working generation version
```bash
sudo nix-env --switch-generation xxxxxxx /nix/var/nix/profiles/system
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
```
