From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure nixos on other Linux distro
Date: Thu, 21 Jan 2021 03:32:13 +0000
Message-ID: <110105.c764210074@nixpkgs.nixlore.dev>
In-Reply-To: <110105@nixpkgs.nixlore.dev>
References: <110105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110105#issuecomment-764210074
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would agree it would be nice to have something like nix-darwin for FHS compliant linux systems. I often want to run GUI packages on Fedora (installed via nix, QT packages are especially troublesome) and frequently run into issues where wrappers/paths that are assumed on nixos are absent. Some of this is addressed by nixGL, but a lot of it isn't.
