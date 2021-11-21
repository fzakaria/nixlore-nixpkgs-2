From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: default memorySize 384 -> 1024
Date: Sun, 21 Nov 2021 15:00:41 +0000
Message-ID: <146804.r811931559@nixpkgs.nixlore.dev>
In-Reply-To: <146804@nixpkgs.nixlore.dev>
References: <146804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146804#pullrequestreview-811931559
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is very sensible.

I should note that VM memory usage probably expands quite quickly because of the disk cache, but I find it hard to imagine that even reserving 1GB _per physical core_ would not be feasible today. So :+1: 

This is similar to https://github.com/NixOS/nixpkgs/pull/144788 but for memory instead of disk.

Reviewed-by: roberth <roberth@users.noreply.github.com>
