From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.13 -> 2.2.0-rc4
Date: Mon, 11 Sep 2023 15:25:04 +0000
Message-ID: <246163.c1714112703@nixpkgs.nixlore.dev>
In-Reply-To: <246163@nixpkgs.nixlore.dev>
References: <246163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246163#issuecomment-1714112703
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit and PR title are both incorrect. 2.1.13 and 2.2.0-rc4

I've applied the kernel module to one of my systems running 6.1.x, but getting a failure from `extra-utils` when trying to overlay the user space tools. Unsure if that is related to this PR or not, and is not a helpful failure.

```
patching /nix/store/1vkvigd0ggmx83gqrr5swnpq383g7wdn-extra-utils/lib/libdevmapper.so.1.02...
patching /nix/store/1vkvigd0ggmx83gqrr5swnpq383g7wdn-extra-utils/lib/libbrotlidec.so.1...
testing patched programs...
hello world
253
mdadm - v4.2 - 2021-12-30
```
