From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Wed, 09 Dec 2020 18:21:07 +0000
Message-ID: <106409.c741959677@nixpkgs.nixlore.dev>
In-Reply-To: <106409@nixpkgs.nixlore.dev>
References: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409#issuecomment-741959677
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1000101 Civ 5 looks related to https://bbs.archlinux.org/viewtopic.php?id=182875

```
$ ./result/bin/steam-run ~/.steam/steam/steamapps/common/Sid\ Meier\'s\ Civilization\ V/Civ5XP
/home/jon//.steam/steam/steamapps/common/Sid Meier's Civilization V/Civ5XP: error while loading shared libraries: libMiles.so: cannot open shared object file: No such file or directory
```

then I get a few more issues, in that ~/.local/share/Steam/ubuntu_32/ isnt' on LD_LIBRARY_PATH, so those are being ignored, and a few other issues.
