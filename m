From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Sun, 05 Dec 2021 03:17:35 +0000
Message-ID: <119433.c986158837@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-986158837
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution:
`fonts.fontDir.enable = true;`
`ln -s /run/current-system/sw/share/X11/fonts ~/.local/share/fonts`
`flatpak install flatseal`
then enable the `All system files` option for your application in flatseal.
