From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk breaks font hinting
Date: Tue, 29 Dec 2020 10:10:53 +0000
Message-ID: <93199.c752022077@nixpkgs.nixlore.dev>
In-Reply-To: <93199@nixpkgs.nixlore.dev>
References: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199#issuecomment-752022077
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to read that @layus. Since September 2020 the overlay is obsolete, that is, all patches that i had copied in there, are present and meanwhile updated/outdated in `nixpkgs` master. I updated the [Readme](https://github.com/calbrecht/nixpkgs-overlays/blob/master/Readme.md) to reflect that, also added links to the resources i use to debug problems with the setup.

Also, it [seems to be mandatory](https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-751231083) to add to `~/.config/sway/config`
```
exec systemctl --user import-environment
```
