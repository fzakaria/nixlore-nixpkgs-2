From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Thu, 22 Jun 2023 09:46:23 +0000
Message-ID: <238990.c1602337273@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1602337273
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And that's reproducible on my machine:

```
*** WARNING: renaming "_tkinter" since importing it failed: dlopen(/private/tmp/nix-build-python3-3.11.4.drv-0/Python-3.11.4/build/lib.macosx-11.0-arm64-3.11/_tkinter.cpython-311-darwin.so, 0x0002): symbol not found in flat namespace '_TclBN_mp_clear'

Following modules built successfully but were removed because they could not be imported:
_tkinter             
```
