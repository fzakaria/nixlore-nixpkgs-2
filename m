From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Mon, 10 Jan 2022 14:51:34 +0000
Message-ID: <153540.c1008947370@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1008947370
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, it looks more interesting.

I searched Repology and found some interesting things...
- There are two helper projects that can be useful in the future:
  - [easy-novnc](https://repology.org/project/easy-novnc/information), a Go package
  - [pve-novnc](https://repology.org/project/pve-novnc/information), an HTML5 app

- About the [AUR script](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=novnc):
  - it includes a [systemd service file](https://aur.archlinux.org/cgit/aur.git/tree/novnc.service?h=novnc). Unfortunately I am not proficient on such things of initialization, servers etc., so I am not of much help here;

  - it suggests the following install script. Can you follow this recipe?
    > install -Dm755 utils/novnc_proxy "$out/bin/novnc"
    > install -dm755 "$out/share/webapps/novnc/"
    > cp -a app core po vendor vnc.html karma.conf.js package.json vnc_lite.html "$out/share/webapps/novnc/"
