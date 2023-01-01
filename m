From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Sun, 01 Jan 2023 14:37:59 +0000
Message-ID: <156121.c1368458593@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1368458593
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this fixed by https://github.com/NixOS/nixpkgs/pull/172849? I can't reproduce this issue, `rm -rf /boot/*; NIXOS_INSTALL_BOOTLOADER=1 nixos-rebuild switch` works fine for me with systemd-boot. @Atemu which NixOS release did you experience this on?
 
> ```
> mktemp: failed to create file via template ‘/mnt/tmp.p7wN2peYyL/tmp.XXXXXXXXXX’: No such file or directory
> ```

That's a different issue which is now fixed, see https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1368423880.
