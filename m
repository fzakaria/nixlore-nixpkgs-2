From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: build iso_minimal_new_kernel for stable
Date: Tue, 06 Dec 2022 12:26:32 +0000
Message-ID: <204773.c1339248452@nixpkgs.nixlore.dev>
In-Reply-To: <204773@nixpkgs.nixlore.dev>
References: <204773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204773#issuecomment-1339248452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted on matrix by @K900 ZFS is a lot of times broken for the latest kernel, so instead of not having any latest kernel we should remove zfs.


Maybe this is already handled by https://github.com/SuperSandro2000/nixpkgs/blob/iso_minimal_new_kernel/nixos/modules/profiles/base.nix#L60-L62 ?
