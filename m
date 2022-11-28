From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Drivers disables Wayland on GNOME-43
Date: Mon, 28 Nov 2022 22:53:45 +0000
Message-ID: <203355.c1329858674@nixpkgs.nixlore.dev>
In-Reply-To: <203355@nixpkgs.nixlore.dev>
References: <203355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203355#issuecomment-1329858674
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `noveau` drivers fixed it for me.
https://github.com/JanKaifer/nixos/blob/15f38b686f309cfaa3a01e8b545e29e8b6172af0/machines/pearbox/configuration.nix#L24
