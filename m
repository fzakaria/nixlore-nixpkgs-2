From: "dalvescb" <dalvescb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install KDE global themes
Date: Fri, 18 Dec 2020 00:20:26 +0000
Message-ID: <106602.c747788227@nixpkgs.nixlore.dev>
In-Reply-To: <106602@nixpkgs.nixlore.dev>
References: <106602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106602#issuecomment-747788227
X-GitHub-Login: dalvescb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also experiencing this 
 - system `x86_64-linux`
 - host-os `NixOS 20.09.2238.b94726217f7 (Nightingale)`
 - multi-user?: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `nixos https://nixos.org/channels/nixos-20.09`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
 
In case anyone's wondering, a workaround is just downloading the .tar.gz for the theme directly from the KDE store and extracting it to `~/.local/share/plasma/look-and-feel/` (and I'm guessing I should write a nix derivation for this once I stop being a nix noob)
