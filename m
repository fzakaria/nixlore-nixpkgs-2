From: "matu3ba" <matu3ba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild offline
Date: Thu, 07 Apr 2022 13:20:34 +0000
Message-ID: <151548.c1091729348@nixpkgs.nixlore.dev>
In-Reply-To: <151548@nixpkgs.nixlore.dev>
References: <151548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151548#issuecomment-1091729348
X-GitHub-Login: matu3ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The suggested workaround did not work for me with the latest nixos installer https://channels.nixos.org/nixos-21.11/latest-nixos-plasma5-x86_64-linux.iso (its an older laptop without uefi support)
For me the driver was also not correctly setup with wpa_supplicant.~~

was stupid beginners mistake: should have used `sudo nixos-install` instead of `sudo nixos-rebuild switch`, since the build iso was booted.
