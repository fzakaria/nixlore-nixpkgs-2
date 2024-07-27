From: "unlux" <unlux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell crashes on login
Date: Sat, 27 Jul 2024 07:35:50 +0000
Message-ID: <234265.c2253928478@nixpkgs.nixlore.dev>
In-Reply-To: <234265@nixpkgs.nixlore.dev>
References: <234265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234265#issuecomment-2253928478
X-GitHub-Login: unlux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here, multiple failed logins, sometimes **blank grey screen with cursor working after login** ( i presume that the main thing isnt working because the mouse doesnt have the flat profile applied ) -> when that happens,
1. i press `ctrl+alt+f2` to go to tty2(you can go to any one), 
2. there, `systemctl status gdm` outputs that the process 
    1. then, i run `pkill gdm` ( sometimes works without `sudo` and sometimes doesn't)
    -  gdm starts up properly, working as expected, logs in in the first try
    2. if you press `ctrl+alt+f1`(for tty1), you can see the gnome desktop ( with your wallpaper and all customization )
    - you cannot see your mouse, you cannot give any input, by every means of input, it stays unresponsive
    - but, the time in the panel updates, if you have `vitals` extension, you can see it update too. but you cannot do anything
    - and once you get here, you cannot go to another tty by pressing any amounts of `ctrl+alt+F-num`
    - and the only means of recovery is hard reboot by long pressing the power button,

i hope this helps in the diagnosis, would love to help in any way.
