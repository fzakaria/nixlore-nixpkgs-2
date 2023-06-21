From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Wed, 21 Jun 2023 20:06:59 +0000
Message-ID: <238990.c1601601930@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1601601930
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log on Hydra is at https://hydra.nixos.org/log/xlb9h04hjnari8gncwzdnc1phzn0jg8d-python3-3.10.12.drv:

```
*** WARNING: renaming "_tkinter" since importing it failed: /nix/store/glk21f0vr9lfjjmw6qh0rky9haslhijr-expat-2.5.0/lib/libexpat.so.1: invalid ELF header
```

I'm not able to reproduce it by doing `nix-build -A python310Packages.tkinter.src --check`.
