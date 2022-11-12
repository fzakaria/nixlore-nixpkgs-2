From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM resets selected session type on DE updates
Date: Sat, 12 Nov 2022 22:47:55 +0000
Message-ID: <200942.c1312588816@nixpkgs.nixlore.dev>
In-Reply-To: <200942@nixpkgs.nixlore.dev>
References: <200942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200942#issuecomment-1312588816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only tell you that GDM gets the last used session from AccountsService and we are [forcing the value](https://github.com/NixOS/nixpkgs/blob/a832695c57f971113cb0b93e1b0022046268b0fe/nixos/modules/services/x11/display-managers/gdm.nix#L159) when `services.xserver.displayManager.defaultSession` is set. Not really familiar with SDDM.
