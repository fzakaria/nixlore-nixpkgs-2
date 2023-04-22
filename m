From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd stage 1: Unhide docs and round out assertions about unsupported features.
Date: Sat, 22 Apr 2023 12:17:14 +0000
Message-ID: <226237.c1518633144@nixpkgs.nixlore.dev>
In-Reply-To: <226237@nixpkgs.nixlore.dev>
References: <226237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226237#issuecomment-1518633144
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli, those are being set automatically by the ZFS module so I think that module needs to be updated to conditionalize some of the `boot.initrd.` settings it does based on `boot.initrd.systemd.enable`
