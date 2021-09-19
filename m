From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/lock-kernel-modules: use `udevadm settle`"
Date: Sun, 19 Sep 2021 10:07:06 +0000
Message-ID: <138473.c922447883@nixpkgs.nixlore.dev>
In-Reply-To: <138473@nixpkgs.nixlore.dev>
References: <138473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138473#issuecomment-922447883
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need add this services to depending:
 - vsftpd (modules - ip_conntrack_ftp)
 - nftables (modules - nft_reject, nft_synproxy and nft_redir)
