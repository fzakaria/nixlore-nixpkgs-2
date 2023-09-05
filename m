From: "erinmel" <erinmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Tue, 05 Sep 2023 15:19:01 +0000
Message-ID: <157101.c1706823647@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1706823647
X-GitHub-Login: erinmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah... I have a problem with wlr/worspaces and I dont know what it is, I reainstalled waybar, waybar-hyprland, xdg-portarl-hyprland. and nothing.

`$waybar
[2023-09-05 09:13:17.502] [info] Using configuration file /home/eri/.config/waybar/config.jsonc
[2023-09-05 09:13:17.502] [info] Using CSS file /home/eri/.config/waybar/style.css
[2023-09-05 09:13:17.517] [info] Hyprland IPC starting
[2023-09-05 09:13:17.612] [info] Bar configured (width: 1920, height: 40) for output: eDP-1

And I have this output. but waybar dosn't show wrl/workspaces. 
![image](https://github.com/NixOS/nixpkgs/assets/103050349/06ff745d-df84-4624-a915-d9e4d7b936fb)

`
[...]
"modules-left": ["clock","hyprland/language", "wlr/workspaces"],
    "modules-center": ["wlr/taskbar"],
    "modules-right": ["network", "bluetooth", "custom/separator", "tray","custom/power_profile","battery","backlight","pulseaudio","pulseaudio#microphone"],

    "wlr/workspaces": {
        "on-click": "activate",
        "format" : "{icon}",
        "format-icons": {
            "1": "󰍴",
	        "2": "",
	        "3": "󰔷",
	        "4": "󰆢",
	        "5": "󰜀",
	        "6": "󰋙",
	        "7": "󰏄",
	        "8": "",  
	        "9": "",
	        "10":"󰻃"
        },
	    "sort-by-number": true
    },
    [...]`
    
    that's part of my config of waybar
