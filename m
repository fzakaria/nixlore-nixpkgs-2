From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Fri, 12 Nov 2021 20:18:29 +0000
Message-ID: <145382.c967476309@nixpkgs.nixlore.dev>
In-Reply-To: <145382@nixpkgs.nixlore.dev>
References: <145382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145382#issuecomment-967476309
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for doing these. Please have a look at the collision and add it to `extensionRenames.nix`. Note that we already have a manually packaged version of `unredirect@vaina.lt`, and that we are using a custom name due to backwards compatibility. (Also, feel free to ping me for review on anything extensions-related)

I've seen the new entry but left it because of https://github.com/NixOS/nixpkgs/blob/933dab8b5f6c44ff8135ab875ca10b9de704876d/pkgs/desktops/gnome/extensions/extensionRenames.nix#L74 since this causes no collision. Should I rename it to `disable-unredirect-fullscreen-windows-2`?
