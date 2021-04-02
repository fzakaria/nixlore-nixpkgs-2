From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools-ng: 1.0.4 -> 1.1.0
Date: Fri, 02 Apr 2021 16:20:26 +0000
Message-ID: <118284.c812599887@nixpkgs.nixlore.dev>
In-Reply-To: <118284@nixpkgs.nixlore.dev>
References: <118284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118284#issuecomment-812599887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 would you mind checking whether this is still broken on Darwin?

yeah
```
Undefined symbols for architecture x86_64:
  "_utimensat", referenced from:
      _set_attribs in rdsquashfs-restore_fstree.o
ld: symbol(s) not found for architecture x86_64
```
