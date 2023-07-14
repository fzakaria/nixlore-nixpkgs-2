From: "ThorbenJ" <ThorbenJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Fri, 14 Jul 2023 09:04:40 +0000
Message-ID: <147650.c1635543554@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-1635543554
X-GitHub-Login: ThorbenJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Magic. It built successfully and as soon as nixos-rebuild switch completed my X desktop resized to match my monitor (automatically).

I just used my own local vmware-guest.nix (disabling the system one), in which I made the two changes that are in kjeremy's PR ^

Thank you.
