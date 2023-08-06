From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Sun, 06 Aug 2023 13:52:43 +0000
Message-ID: <246897.c1666867989@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-1666867989
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely agree with not following grub

A systemd service should work, but that kinda goes against the use case of mirroring the ESP: Booting with complete redundancy
Then you have a "master" esp and "slave" esp(s)
