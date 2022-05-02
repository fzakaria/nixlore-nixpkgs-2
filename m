From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is GRUB enabled by default?
Date: Mon, 02 May 2022 00:24:55 +0000
Message-ID: <171133.c1114380040@nixpkgs.nixlore.dev>
In-Reply-To: <171133@nixpkgs.nixlore.dev>
References: <171133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171133#issuecomment-1114380040
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too sure if its possible to detect when a bootloader is required. I tried disabling systemd-boot and setting boot.loader.grub.enable to false but my config built without any errors. That being said, I'm not brave enough to actually run nixos-rebuild with elevated permissions
