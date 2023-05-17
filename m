From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpsoffice: don't need wrapGAppsHook nor wrapQtAppsHook & use autoPatchelfIgnoreMissingDeps
Date: Wed, 17 May 2023 05:54:51 +0000
Message-ID: <232244.c1550780153@nixpkgs.nixlore.dev>
In-Reply-To: <232244@nixpkgs.nixlore.dev>
References: <232244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232244#issuecomment-1550780153
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing  `libxslt`, `gdk-pixbuf`, `xorg.libXrandr`, `xorg.libXcomposite`, `cups` and `pango` from `buildInputs`, and it builds successfully and works well under my basic tests. Are they necessary for some reason?
