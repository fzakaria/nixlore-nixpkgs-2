From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Sun, 23 Jan 2022 16:23:18 +0000
Message-ID: <142034.c1019518734@nixpkgs.nixlore.dev>
In-Reply-To: <142034@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#issuecomment-1019518734
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of superficial research, maybe https://wiki.archlinux.org/title/Wayland#SDL2 works for you, i. e. `SDL_VIDEODRIVER=wayland snis_launcher`? (SNIS uses SDL2). If it does, we could add a wrapper to the derivation that automatically adds that env var for all Wayland users
