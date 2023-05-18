From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: mark it as broken on i686-linux
Date: Thu, 18 May 2023 23:03:59 +0000
Message-ID: <232702.rc1198380020@nixpkgs.nixlore.dev>
In-Reply-To: <232702.patch.2197e0cbd6d7@nixpkgs.nixlore.dev>
References: <232702@nixpkgs.nixlore.dev> <232702.patch.2197e0cbd6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232702#discussion_r1198380020
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -341,6 +341,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> +- `i686-linux` NixOS tests requiring a system image (i.e. boot-related, etc.) are broken until [LKL](https://lkl.github.io/) is fixed on i686-linux or someone introduces a slowpath in `make-disk-image` for creating images without `cptofs` (fully in VM for example) which would only depend on QEMU then.

Not sure breakages warrant release notes entries.
