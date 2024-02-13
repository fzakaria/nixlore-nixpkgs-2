From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Tue, 13 Feb 2024 23:29:54 +0000
Message-ID: <229318.c1942849653@nixpkgs.nixlore.dev>
In-Reply-To: <229318@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#issuecomment-1942849653
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc We should probably replicate whatever systemd does for `/etc/crypttab`, because it's functionally the same role. And I believe systemd provides an infinite timeout for `crypttab` password entry. I don't much care about which way it's done; I just think it should be consistent.
