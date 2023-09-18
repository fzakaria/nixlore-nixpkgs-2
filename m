From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt.platformTheme = "gnome" breaks tray icon in telegram when used outside of gnome
Date: Mon, 18 Sep 2023 11:11:05 +0000
Message-ID: <255736.c1723196543@nixpkgs.nixlore.dev>
In-Reply-To: <255736@nixpkgs.nixlore.dev>
References: <255736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255736#issuecomment-1723196543
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right. Well, still, any reason you avoid it?

~If it's due to it not supporting qt6, you can [set `qt.style.package` to qt6gtk2](https://github.com/Misterio77/nix-config/blob/main/home/misterio/features/desktop/common/qt.nix#L8). You miiight also have to [mess with `profileRelativeSessionVariables`](https://github.com/Misterio77/nix-config/blob/1772ee2a60c3b7f71c2f434b97e58c9a89a7fc66/hosts/common/global/default.nix#L36). Using the gtk2 platform theme automatically pulls qt6gtk2 on nixos (https://github.com/NixOS/nixpkgs/pull/245571), but we still gotta replicate that change in hm as well.~ Was early in the morning and for some reason I thought this was raised in the HM repo, lol.
