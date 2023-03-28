From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland crashes gdm (Gnome) on nixos-unstable
Date: Tue, 28 Mar 2023 01:33:54 +0000
Message-ID: <223458.c1486081364@nixpkgs.nixlore.dev>
In-Reply-To: <223458@nixpkgs.nixlore.dev>
References: <223458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223458#issuecomment-1486081364
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the same issue. After updating to latest nixos-unstable, the boot hangs just before login screen
I think this is related to #223331, at least the workaround posted there worked for me also
> The workaround for now is to rollback to mesa 22 with `hardware.opengl.mesaPackage = pkgs.mesa_22;`
