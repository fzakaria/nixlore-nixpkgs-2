From: "wllianwd" <wllianwd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Thu, 09 Dec 2021 16:39:41 +0000
Message-ID: <149539.c990022045@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-990022045
X-GitHub-Login: wllianwd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey peeps, I can see this was fixed but I still get the same error, what needs to be done to fix?
Here my flake: https://github.com/wllianwd/my-nix-os/blob/main/flake.nix
And I'm updating the system using:
```
nix flake update
sudo nixos-rebuild switch --flake .#
```
Here the diff with latest working configs:
```
    ~  nix store diff-closures /nix/var/nix/profiles/system-86-link /nix/var/nix/profiles/system-88-link                                                                                                                 ✔  17:40:29  
adwaita-qt: 1.4.0 → 1.4.1
asar: +13.4 KiB
bash: 5.1-p8 → 5.1-p12
bash-interactive: 5.1-p8 → 5.1-p12
electron: 13.6.2 → ∅, -183668.3 KiB
eog: 41.0 → 41.1
fwupd: 1.7.1 → 1.7.2, -78.9 KiB
fwupd-efi: ∅ → 1.1, +61.7 KiB
gd: ∅ → 2.3.2, +836.8 KiB
git: 2.33.1 → 2.34.0, +843.9 KiB
gnome-connections: 41.1 → 41.2
gnome-control-center: 41.1 → 41.2
gnome-initial-setup: 41.0 → 41.2
gnome-maps: 41.1 → 41.2
gnome-software: 41.1 → 41.2, +45.9 KiB
idea-community: 2021.2.3 → 2021.3, +414955.7 KiB
initrd-kmod-blacklist: ∅ → ε
initrd-linux: -83.2 KiB
kubectl: +8.0 KiB
ldns: 1.7.1 → 1.8.0
libgphoto2: +286.4 KiB
libnftnl: 1.2.0 → 1.2.1
libselinux: 3.0 → 3.3, +41.7 KiB
libsepol: 3.0 → 3.3, +264.6 KiB
linux: -678.7 KiB
mdadm.conf: ∅ → ε
mesa: 21.2.5 → 21.2.6
nftables: 1.0.0 → 1.0.1
nixos: +10.8 KiB
nixos-manual: +23.7 KiB
nixos-system-nixos: 22.05.20211129.8a30877 → 22.05.20211206.bc5d683
nss: 3.72 → 3.73
obsidian: 0.12.19 → ∅, -21971.0 KiB
postgresql: 13.4 → 13.5
python3.9-importlib-metadata: 4.8.1 → 4.8.2
sof-firmware: 1.9 → 1.9.2, +597.1 KiB
steam-runtime: 0.20210906.1 → 0.20211102.0, -628.0 KiB
strace: 5.14 → 5.15, +89.5 KiB
udisks: 2.8.4 → 2.9.4, +119.8 KiB
yelp: 41.1 → 41.2
yelp-xsl: 41.0 → 41.1
zoom: 5.8.4.210 → 5.8.6.739, +3629.9 KiB
```
