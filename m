From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland crashes gdm (Gnome) on nixos-unstable
Date: Tue, 28 Mar 2023 02:35:20 +0000
Message-ID: <223458.c1486119728@nixpkgs.nixlore.dev>
In-Reply-To: <223458@nixpkgs.nixlore.dev>
References: <223458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223458#issuecomment-1486119728
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to work around this issue with `hardware.opengl.mesaPackage = pkgs.mesa;` on GNOME Wayland.

Graphic card: Intel® Xe Graphics (TGL GT2)
