From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: fix applying capabilities
Date: Mon, 25 Jan 2021 14:35:49 +0000
Message-ID: <109342.c766858623@nixpkgs.nixlore.dev>
In-Reply-To: <109342@nixpkgs.nixlore.dev>
References: <109342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109342#issuecomment-766858623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that (normal) aarch64 is little endian.
```
[vcunat@aarch64.nixos.community:~]$ lscpu | grep Endian
Byte Order:          Little Endian
```
EDIT: or more concretely that we don't have any big endian among hydra.nixos.org platforms.
