From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on how to improve Linux kernel maintenance a bit
Date: Mon, 04 Oct 2021 03:32:40 +0000
Message-ID: <140281.c933114206@nixpkgs.nixlore.dev>
In-Reply-To: <140281@nixpkgs.nixlore.dev>
References: <140281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140281#issuecomment-933114206
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just one more detail. For zfs, there is the `latestCompatibleLinuxPackages = linuxPackages_5_14;` to track the latest kernel version compatible with zfs. It would be really nice to have something like `latestCompatibleHardened`.

I don't use hardened yet, but I am interested in it, the second choice would be amazing.
