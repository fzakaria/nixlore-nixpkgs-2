From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop crashes on native wayland
Date: Sun, 12 Sep 2021 14:14:38 +0000
Message-ID: <137530.c917644589@nixpkgs.nixlore.dev>
In-Reply-To: <137530@nixpkgs.nixlore.dev>
References: <137530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137530#issuecomment-917644589
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, I planned to reference that one. I wondered myself, but I'm getting far less output and element-desktop actually crashes
```console
$ nix run nixpkgs#element-desktop -- --enable-features=UseOzonePlatform --ozone-platform=wayland
/home/malte/.config/Element exists: yes
/home/malte/.config/Riot exists: no
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en-us
Fetching translation json for locale: en-us
Resetting the UI components after locale change
Resetting the UI components after locale change
fish: Job 1, 'nix run nixpkgs#element-desktop…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
