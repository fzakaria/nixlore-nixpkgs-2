From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift tray applet has no icon in Xfce
Date: Sun, 08 May 2022 21:50:27 +0000
Message-ID: <146435.c1120492725@nixpkgs.nixlore.dev>
In-Reply-To: <146435@nixpkgs.nixlore.dev>
References: <146435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146435#issuecomment-1120492725
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not specific to xfce.

I've found that it can be solved by installing `hicolor-icon-theme` and setting the env variable `XDG_DATA_DIRS=~/.nix-profile/share` (if you installed the icon theme & redshift for your user only, if you're installing it globally a similar path in /run/current-system/... should work as well)
