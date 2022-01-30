From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Sun, 30 Jan 2022 21:37:22 +0000
Message-ID: <126074.c1025236912@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-1025236912
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my first goal will be to get the same error for `mat2` as you do. Because i never managed to get `nautilus-python` source any files.

i have `nautilus-python` and `mat2` both installed.

Do I have to set `NAUTILUS_EXTENSION_DIR` like this?
```
NAUTILUS_EXTENSION_DIR=$(nix-store --query --requisites /run/current-system | grep "nautilus-python-1.2.3$")/lib/nautilus/extensions-3.0 nautilus
```
or is like this?
```
XDG_DATA_DIRS=$(nix-store --query --requisites /run/current-system | grep "mat2")/share/nautilus-python/extensions:$XDG_DATA_DIRS nautilus
```

sorry I am a bit lost here :see_no_evil:
