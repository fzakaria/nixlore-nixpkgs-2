From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Sun, 22 Jan 2023 11:22:07 +0000
Message-ID: <197545.rc1083434254@nixpkgs.nixlore.dev>
In-Reply-To: <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1083434254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -42,18 +78,16 @@ buildPythonPackage rec {
> [...]
>        To run gtimelog successfully on a system that does not have full GNOME 3
>        installed, the following NixOS options should be set:
>        - programs.dconf.enable = true;
>        - services.gnome.gnome-keyring.enable = true;
> -
>        In addition, the following packages should be added to the environment:
>        - gnome.adwaita-icon-theme
>        - gnome.dconf

`gnome.dconf` has long been renamed to `dconf`. But `programs.dconf.enable = true;` is now sufficient.
