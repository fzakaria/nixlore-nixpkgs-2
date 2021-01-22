From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drm/amdgpu crashes on suspend in none+xmonad session
Date: Fri, 22 Jan 2021 19:04:13 +0000
Message-ID: <109048.c765623434@nixpkgs.nixlore.dev>
In-Reply-To: <109048@nixpkgs.nixlore.dev>
References: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048#issuecomment-765623434
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've retested the system with 5.4.91 kernel again and bug is still there. This probably means that ~5.10 is the only one without this issue at the moment~.

For folks who might experience it and are looking for a way to fix it.

```
# somewhere in your configuration.nix
boot.kernelPackages = pkgs.linuxPackages_5_10;
````

I'm closing this issue as this is most probably and upstream bug which can be solved by switching the kernel.
