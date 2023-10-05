From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVMe Issues on recent kernels.
Date: Thu, 05 Oct 2023 04:55:42 +0000
Message-ID: <257159.c1748031329@nixpkgs.nixlore.dev>
In-Reply-To: <257159@nixpkgs.nixlore.dev>
References: <257159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257159#issuecomment-1748031329
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like 6.5.6-rc1 fixed the issue for me, still doing some testing.

Besides the revert already on nixos there are 2 commits regarding nvme:

- a null pointer dereference, and
- something around no NUMA nodes and NVMe

https://lore.kernel.org/stable/20231005013330.6499-1-sj@kernel.org/T/#mb1a49d27e5143194a8dc113678be83a26918c217
