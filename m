From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Mon, 08 Jun 2020 20:35:40 +0000
Message-ID: <89632.c640872148@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640872148
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool that you tried ! sry if I dont answer quickly I am pretty swamped at the moment. Maybe it would accept the extra varialbes if https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/lua-5/build-lua-package.nix#L228 was changed to `$LUAROCKS make --deps-mode=all --tree=$out ''${rockspecFilename}   $PULSEAUDIO_EXTRA_VARIABLES ....` ? I think there is sthg related to that in the luarocks `make` builder.
