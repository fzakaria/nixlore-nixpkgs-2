From: "OfficialBoyfriend" <OfficialBoyfriend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Wed, 07 Sep 2022 07:04:21 +0000
Message-ID: <119433.c1238991404@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1238991404
X-GitHub-Login: OfficialBoyfriend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `cp -R -L /run/current-system/sw/share/X11/fonts ~/.local/share/fonts` to copy all fonts to the user's home directory can temporarily solve the font problem. Of course, this is not a long-term solution.
