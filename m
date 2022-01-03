From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Mon, 03 Jan 2022 20:31:14 +0000
Message-ID: <149812.c1004341264@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1004341264
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also happening for me on i3wm, so this issue is more universal than it seems.

Someone already workaround this on its own package: https://github.com/NixOS/nixpkgs/issues/142014. However I think this should be fixed on `wrapGAppsHook` itself.

See also some discussion in https://github.com/NixOS/nixpkgs/pull/153364.

Pinging @NixOS/gnome.
