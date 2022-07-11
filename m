From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: Install Discover by default
Date: Mon, 11 Jul 2022 09:57:50 +0000
Message-ID: <107988.c1180198042@nixpkgs.nixlore.dev>
In-Reply-To: <107988@nixpkgs.nixlore.dev>
References: <107988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107988#issuecomment-1180198042
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that something like `programs.plasma.discover.enable = mkDefault services.flatpak.enable` would make more sense. (Or, if Discover is installable by itself, simply add it to `optionalPackages` if `services.flatpak.enable` is true)
If someone is using NixOS it doesn't mean they will want to use Flatpak/Snap, and enabling these along with a DE is probably not a nice surprise.
