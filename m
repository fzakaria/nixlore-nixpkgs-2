From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: 0.16.7 -> 0.16.8
Date: Thu, 02 Jul 2020 16:00:43 +0000
Message-ID: <91918.c653092836@nixpkgs.nixlore.dev>
In-Reply-To: <91918@nixpkgs.nixlore.dev>
References: <91918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91918#issuecomment-653092836
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@loewenheim Can you please try the 2 expressions below, one for 3.7 and one for 3.8?

- `nix-build https://github.com/NixOS/nixpkgs/archive/0a8e6ae5093552a471c8e1027227d7d3988424b7.tar.gz -A python37Packages.vdirsyncerStable`
- `nix-build https://github.com/NixOS/nixpkgs/archive/0a8e6ae5093552a471c8e1027227d7d3988424b7.tar.gz -A python38Packages.vdirsyncerStable`

They both work for me.
