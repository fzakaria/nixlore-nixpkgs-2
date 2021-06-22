From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Tue, 22 Jun 2021 22:56:04 +0000
Message-ID: <127389.c866389895@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-866389895
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Krunner seems to also not be working:~~
```
plasmashell[224153]: Could not open library 'libkdeinit5_'.
plasmashell[224153]: Cannot load library /run/current-system/sw/lib/libkdeinit5_: (/run/current-system/sw/lib/haswell/liblibkdeinit5_.so: cannot open shared object file: No such file or directory)
```
~~Notice the `liblibkdeinit5`.. not sure why is that.~~

Edit: fixed this; it seems the new packages add a new incompatible `krunner` shortcut entry to my `~/.config/kglobalshortcutsrc`; I reset both and restarted and it fixed itself.
