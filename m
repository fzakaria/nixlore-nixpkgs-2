From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: Cannot connect github account
Date: Sun, 11 Sep 2022 19:42:30 +0000
Message-ID: <170419.c1243029795@nixpkgs.nixlore.dev>
In-Reply-To: <170419@nixpkgs.nixlore.dev>
References: <170419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170419#issuecomment-1243029795
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a similar issue, not sure if it's the same. Can't connect either, but it just loads indefinitely and never shows the pop-up the OP had.

am in KDE and enabled the gnome keyring adding 
```
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;
```
to /etc/nixos/configuration.nix

flatpak version of github-desktop works so it should be a problem with the nix package
