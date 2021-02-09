From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some configuration options for gnome not working
Date: Tue, 09 Feb 2021 07:57:08 +0000
Message-ID: <110310.c775745851@nixpkgs.nixlore.dev>
In-Reply-To: <110310@nixpkgs.nixlore.dev>
References: <110310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110310#issuecomment-775745851
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this ` services.flatpak.guiPackages = lib.mkForce []; # don't install gnome-software`. Maybe just add the documentation for this option since it is not present in `man configuration.nix`.
