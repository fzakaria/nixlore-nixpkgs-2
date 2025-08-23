From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5: Incorrect tray icons
Date: Sat, 23 Aug 2025 08:25:03 +0000
Message-ID: <251316.c3216565965@nixpkgs.nixlore.dev>
In-Reply-To: <251316@nixpkgs.nixlore.dev>
References: <251316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251316#issuecomment-3216565965
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using (Hyprland/)waybar and facing a similar issue. For me, including the theme package in the **user packages** i.e. `users.users.<name>.packages = with pkgs; [... kdePackages.breeze-icons ...];` solved the problem.

I think the reason is that it's the package managing the tray who has to be able to find the icon.
For whatever reason I had to include this explicitly in my environment for it to work. It's not the most elegant solution.
