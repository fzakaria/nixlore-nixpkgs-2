From: "dlouwers" <dlouwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Mon, 27 Nov 2023 16:38:53 +0000
Message-ID: <243671.c1828199480@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1828199480
X-GitHub-Login: dlouwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Yarny0, have had an opportunity to try it out on a fresh AMD64 Gnome install. `nixos-rebuild` is complaining about the single quote after `getExe`. If I remove that instead I get `attempt to call something which is not a function but a string with context`. These are not things I am experienced enough with to debug I am afraid. After all I am just installing to be able to learn NixOS. Perhaps it's better for me to write off running NixOS as a desktop guest in VirtualBox as unsupported and try a server installation instead, using SSH to dial in?
