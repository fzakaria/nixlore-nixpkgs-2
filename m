From: "augu5te" <augu5te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add OverlayFs Multiple lower layers support
Date: Sun, 20 Feb 2022 08:32:47 +0000
Message-ID: <118573.c1046188524@nixpkgs.nixlore.dev>
In-Reply-To: <118573@nixpkgs.nixlore.dev>
References: <118573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118573#issuecomment-1046188524
X-GitHub-Login: augu5te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One scenario is a cluster where the nodes are booting from the network with the base system being in ramdisk and an nfs shared nix store is added (this additional layer revealed this issue).
