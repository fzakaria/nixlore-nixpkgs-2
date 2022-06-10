From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] titanion: init at 0.3
Date: Fri, 10 Jun 2022 14:11:13 +0000
Message-ID: <173894.c1152404977@nixpkgs.nixlore.dev>
In-Reply-To: <173894@nixpkgs.nixlore.dev>
References: <173894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173894#issuecomment-1152404977
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested it and the game runs perfectly fine on x86_64-linux NixOS. However, since this is a fully fledged game, I might suggest also adding a desktop item using the makeDesktopItem and copyDesktopItems commands. For examples on how this can be done, check out https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/assaultcube/default.nix#L49-L59
