From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 2.5.13 -> 2.5.16
Date: Wed, 28 Sep 2022 17:08:31 +0000
Message-ID: <192515.c1261210000@nixpkgs.nixlore.dev>
In-Reply-To: <192515@nixpkgs.nixlore.dev>
References: <192515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192515#issuecomment-1261210000
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thinking Weird, the app failed to launch for me with:

Strange, let me check why. I have tested it on two machines and they worked fine. Not sure if it is because I have cached data.

EDIT: @bobby285271 not sure why you are getting this. Here are my logs:
```
[nix-shell:~/.cache/nixpkgs-review/pr-192515]$ ./results/morgen/bin/morgen
Running initial setup routines
Setting up the user data path...
Loading as Main process
Starting with argv ["/nix/store/kab8dz7r5vavx2z8mnc2zrg021sy937k-electron-15.5.2/lib/electron/.electron-wrapped","/nix/store/ahd2576201zw6w9n4asgw21ybdh91hvi-morgen-2.5.16/opt/Morgen/resources/app.asar"]
Initialize sentry
Running mode: production
App ready
User data path: /home/bjorn/.config/Morgen
App data path: /home/bjorn/.config
[57936:0928/201204.480283:ERROR:gpu_init.cc(453)] Passthrough is not supported, GL is swiftshader, ANGLE is
Initializing realm for compaction and migration
Realm total size: 0.0625 MB, used size: 0.03301239013671875 MB, should compact: false
Realm path:  /home/bjorn/.config/Morgen/default.realm
/home/bjorn/.config/autostart/morgen.desktop
[Launcher] enabled
Creating new BrowserWindow for app.html
Creating new BrowserWindow for background.html
/home/bjorn/.config/autostart/morgen.desktop
[Launcher] enabled
^C^C (to kill the application)
```
