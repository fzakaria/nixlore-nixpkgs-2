From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Sat, 22 Jan 2022 03:09:34 +0000
Message-ID: <156121.c1019028167@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1019028167
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this an upstream systemd-boot change that causes install to not `mkdir -p` ? AFAICT, even with recent changes to nixpkgs->nixos systemd loader, it should be triggering the `bootctl install` path since I'm setting `NIXOS_INSTALL_BOOTLOADER`.
