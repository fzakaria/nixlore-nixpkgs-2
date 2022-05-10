From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Tue, 10 May 2022 19:55:36 +0000
Message-ID: <158044.c1122802289@nixpkgs.nixlore.dev>
In-Reply-To: <158044@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#issuecomment-1122802289
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the program runs fine, it doesn't keep the credentials for the various services (dunno if voluntary or an upstream bug). I tried to install a game from GOG but it fails, hereis the error for a Linux game.

```
Verifying archive integrity... All good.
Uncompressing Darwinia (GOG.com)  100%  
Collecting info for this system...
Operating system: linux
CPU Arch: x86_64
trying mojosetup in bin/linux/x86_64
USING 
./startmojo.sh: ligne 55: /tmp/selfgz304947047/bin/linux/x86_64/mojosetup: No such file or directory
Error: Couldn't run mojosetup
/home/jeux/Games/_Collection/GOG/Darwinia - 10000th Anniversary Edition/darwinia_2_2_0_169_g706f93f4_gnu_linux_full_55550.sh: ligne 517: /bin/rm: No such file or directory
```
