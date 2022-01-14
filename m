From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia support in both docker and podman seems to be broken
Date: Fri, 14 Jan 2022 13:23:58 +0000
Message-ID: <136920.c1013113002@nixpkgs.nixlore.dev>
In-Reply-To: <136920@nixpkgs.nixlore.dev>
References: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920#issuecomment-1013113002
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ldconfig = "@/nix/store/4687f3vcym7a3ipjh0lfm5qlr12m76nr-glibc-2.33-59-bin/bin/ldconfig"

This is correct. See https://github.com/NVIDIA/libnvidia-container/blob/20454a6ae96750c693202257fbf34da75a40d3ef/src/nvc_ldcache.c#L353-L357.

Let me see if I can reproduce.
