From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 09:24:15 +0000
Message-ID: <93365.c660912386@nixpkgs.nixlore.dev>
In-Reply-To: <93365@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#issuecomment-660912386
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I have tried the following but it's tedious to remember all the phases to type manually

`nix-shell -I nixpkgs=$(pwd) -p spacevim --pure`. (the `-p` argument ensures that the built package appears in your `nix-shell`)
