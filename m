From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 02 Apr 2021 17:55:40 +0000
Message-ID: <105026.c812640856@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-812640856
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If system is detected at build time, does it mean there will need to be a different binary for M1? And the install script (or the user) will have to select the correct tarball during installation?

I guess as long as my nix binary is x86_64:

```
$ file `which nix`
/nix/var/nix/profiles/default/bin/nix: Mach-O 64-bit executable x86_64
```

… I'll have to explicitly configure system through my nix.conf, correct?
