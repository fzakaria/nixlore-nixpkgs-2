From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Drivers disables Wayland on GNOME-43
Date: Thu, 16 Nov 2023 13:01:30 +0000
Message-ID: <203355.c1814395262@nixpkgs.nixlore.dev>
In-Reply-To: <203355@nixpkgs.nixlore.dev>
References: <203355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203355#issuecomment-1814395262
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did someone find any solution to this? my wayland gets disabled when I try to use nvidia drivers, also when setting
hardware.nvidia.modesetting.enable = true;
I dont see my cursor and hyprland starts acting glitchy, my problem is severe since I am developing a game in SFML and the code compiles and runs in my macOS mbp m1 but when I try to compile it in NixOS (x86_64 with gtx1080) I get a segmentation fault when creating the window

sf::RenderWindow window(sf::VideoMode::getDesktopMode(), "Pong", sf::Style::Default, settings);

the code runs and compiles properly in macOS but when I try to reproduce and play my game in my NixOS enviroment with wayland and xserver somehow I get a segmentation fault in this line, but according to the guys from the SFML discord server its properly defined (they checked all my code)

I tried the noveau drivers but no luck as well, the moderators from the SFML discord server claim that its an issue with my gpu drivers but no idea how to fix that
without ditching hyprland
