From: "vkleen" <vkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Tue, 25 Apr 2023 17:01:03 +0000
Message-ID: <228018.c1522127365@nixpkgs.nixlore.dev>
In-Reply-To: <228018@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#issuecomment-1522127365
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further testing: setting `KBUILD_IMAGE=vmlinux.strip.gz` and getting rid of the extra `makeFlags` produces a bootable image. At least after manually `gunzip`ing, either in the bootloader (which for my machine is a full Linux system in itself) or before.
