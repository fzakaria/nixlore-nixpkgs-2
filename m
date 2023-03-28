From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland crashes gdm (Gnome) on nixos-unstable
Date: Tue, 28 Mar 2023 03:14:48 +0000
Message-ID: <223458.c1486143285@nixpkgs.nixlore.dev>
In-Reply-To: <223458@nixpkgs.nixlore.dev>
References: <223458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223458#issuecomment-1486143285
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to work around this issue with `hardware.opengl.mesaPackage = pkgs.mesa;` on GNOME Wayland.
> 
> Graphic card: Intel® Xe Graphics (TGL GT2)

Totally worked! Thanks @samhug and @SamLukeYes !  

Should I leave this open as this is a bug or a new config that needs to be applied to 23.05?
