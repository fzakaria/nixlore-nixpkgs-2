From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Short-timed periodic freezes in Firefox
Date: Fri, 22 Jan 2021 12:24:55 +0000
Message-ID: <106018.c765362642@nixpkgs.nixlore.dev>
In-Reply-To: <106018@nixpkgs.nixlore.dev>
References: <106018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106018#issuecomment-765362642
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this problem. The short-timed periodic freezes happen in

- Mozilla Firefox 84.0.2
- Thunderbird 78.6.1
- KeePassXC 2.6.2

They **don't** happen in:

- Chromium 87.0.4280.141

I'm using Plasma 5 and nixpkgs from 2eaeea7983d96469b61a0bf6e97ece9b4f78f966.

```
$ lspci | grep HD
00:02.0 VGA compatible controller: Intel Corporation UHD Graphics 620 (Whiskey Lake) (rev 02)
$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.10, channels(haslersn): "", nixpkgs: /nix/store/a9273mn03k5f208qqdwcs2s9m55nis7y-nixpkgs
```
