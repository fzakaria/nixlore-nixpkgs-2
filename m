From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox-modules-6.1.16-5.10.15 is broken and linuxPackages_5_8 has disappeared
Date: Sun, 07 Mar 2021 21:40:46 +0000
Message-ID: <113166.c792358204@nixpkgs.nixlore.dev>
In-Reply-To: <113166@nixpkgs.nixlore.dev>
References: <113166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113166#issuecomment-792358204
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now got fixed.
https://github.com/unclechu/nixos-config/commit/b158231e4b15c2b2e7b813852437b517af65d564

After an update to this release:
https://releases.nixos.org/nixos/20.09/nixos-20.09.3383.37b47da04ca
I managed to rebuild NixOS with `boot.kernelPackages = pkgs.linuxPackages_latest`.
