From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Tue, 23 Mar 2021 16:21:40 +0000
Message-ID: <98100.c805040654@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-805040654
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to be able to `nixos-rebuild` again I have to get rid of all old
> generations that include the wrong path.
> 
> Workaround: To delete all old generations I used `sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +1`.

This also affects nixos-install. It's been hours of starring at the configuration until ending up deleting /mnt/nix and /mnt/var and rerunning - fixing it. This is one of those issue which can drive newcomers into complete madness.
