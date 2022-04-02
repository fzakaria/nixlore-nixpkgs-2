From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Sat, 02 Apr 2022 15:39:49 +0000
Message-ID: <166838.c1086664133@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1086664133
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any experience in cross compilation.

It seems that `switch-to-configuration` is treated as a bash script even though it's actually a Perl script. Could you try to run `/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration` (don't worry, if you don't pass any arguments to this script it won't do anything) on both of your computers?

From a quick look I didn't notice anything at odds with the way `pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh` calls `switch-to-configuration`.
