From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After an upgrade from nixos-20.09 to nixos-unstable, `nixos-rebuild` segfaults
Date: Wed, 31 Mar 2021 11:40:42 +0000
Message-ID: <117835.c810997889@nixpkgs.nixlore.dev>
In-Reply-To: <117835@nixpkgs.nixlore.dev>
References: <117835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117835#issuecomment-810997889
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try leaving the hardened profile applied, and setting

```
environment.memoryAllocator.provider = "libc";
```
