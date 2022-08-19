From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Fri, 19 Aug 2022 15:29:35 +0000
Message-ID: <186963.c1220809024@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1220809024
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the solution 5. : https://github.com/PaulGrandperrin/nixpkgs/commit/c871063bf35b76c19d8b494ecda0b45ae7c51459

And it works perfectly for me ;)

EDIT: The `umount /nix` should be done after the `pivot_root` but I don't know where that is
