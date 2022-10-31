From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] wxGTK30-gtk2: migrate most packages to wxGTK{32,30-gtk3}
Date: Mon, 31 Oct 2022 08:31:03 +0000
Message-ID: <198552.r1161491493@nixpkgs.nixlore.dev>
In-Reply-To: <198552@nixpkgs.nixlore.dev>
References: <198552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198552#pullrequestreview-1161491493
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As maintainer of the urbackup client, I tested that and it seems to work, however several other packages failed to build as result of this PR:
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/198552

10 packages failed to build:
perl534Packages.AlienWxWidgets perl534Packages.AppMusicChordPro perl534Packages.Wx perl534Packages.WxGLCanvas perl536Packages.AlienWxWidgets perl536Packages.AppMusicChordPro perl536Packages.Wx perl536Packages.WxGLCanvas slic3r springLobby
```
