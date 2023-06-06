From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Tue, 06 Jun 2023 13:49:03 +0000
Message-ID: <226867.c1578806126@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1578806126
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not fix your issue, but try it with this : 
![image](https://github.com/NixOS/nixpkgs/assets/14914796/25ca6fa2-602f-4ade-83d2-ff5c970f4614)

EDIT: Also @yswtrue are you running with an Nvidia GPU or not Wayland ? If yes, you should try everything `wayland-egl` related as well.

EDIT2: I've found this so I believe it should work, but something may be wrong, I may need to look at the Nix definition of the package and compare with the way it is packaged for ArchLinux and see if there is anything that could explain what's going on.
![image](https://github.com/NixOS/nixpkgs/assets/14914796/40221b26-547e-4cb4-8a0c-61568b2190c4)

There could be also issues regarding Wayland + Plasma : 
> Note: Although it is possible to launch Plasma under Wayland, there are some missing features and known problems. See [Wayland Showstoppers](https://community.kde.org/Plasma/Wayland_Showstoppers) for a list of issues and the Plasma on Wayland workboard for the current state of development. Use Xorg for the most complete and stable experience.


If you could try another desktop environment, maybe Sway if possible, if you cannot, I will give this a try in a VM under the latest NixOS when I have some time.
