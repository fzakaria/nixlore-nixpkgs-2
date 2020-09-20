From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Sun, 20 Sep 2020 20:25:34 +0000
Message-ID: <95248.c695831988@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-695831988
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of patches `gdm` will probably need something similar to https://github.com/NixOS/nixpkgs/blob/684d691c6e9d49d3aab96f4053d011c225aa75bf/pkgs/desktops/gnome-3/core/rygel/add-option-for-installation-sysconfdir.patch after conversion to meson. I have an ugly hack for now but ideally it needs separation between sysconfdirs configured for the build and installation.
