From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Fri, 03 Mar 2023 10:06:53 +0000
Message-ID: <219330.c1453279491@nixpkgs.nixlore.dev>
In-Reply-To: <219330@nixpkgs.nixlore.dev>
References: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330#issuecomment-1453279491
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aborting with `^C` and rerunning above `nixos-install` with `--no-bootloader` this time seemingly finishes the installation:
```
[...]
setting up /etc...
setting up /etc...
setting root password...
New password:
Retype new password:
passwd: password updated successfully
installation finished!

```
(Yes, /etc is set up twice this time.)
