From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx + systemd confinement broken recently
Date: Mon, 31 Aug 2020 15:08:21 +0000
Message-ID: <96840.c683839018@nixpkgs.nixlore.dev>
In-Reply-To: <96840@nixpkgs.nixlore.dev>
References: <96840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96840#issuecomment-683839018
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be confirmed, but I guess that the case where `ExecReload=` is a list is not handled by `systemd-confinement.nix`:
https://github.com/NixOS/nixpkgs/blob/73cff3d2c27c61804498bc697fe43cdbb4678b0c/nixos/modules/security/systemd-confinement.nix#L138
