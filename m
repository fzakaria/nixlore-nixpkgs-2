From: "TannerYoung" <TannerYoung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Tue, 10 Sep 2024 05:10:15 +0000
Message-ID: <249616.c2339631537@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-2339631537
X-GitHub-Login: TannerYoung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be related to https://discourse.nixos.org/t/org-gtk-settings-filechooser-is-not-installed-when-running-i3/24373


This was fixed for me by setting `programs.dconf.enable = true;` on the nix system config.
