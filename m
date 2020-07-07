From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Noto Mono -> Noto Sans Mono
Date: Tue, 07 Jul 2020 16:24:23 +0000
Message-ID: <92593.c654976216@nixpkgs.nixlore.dev>
In-Reply-To: <92593@nixpkgs.nixlore.dev>
References: <92593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92593#issuecomment-654976216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fontconfig uses a different font, it goes through available fonts alphabetically, on my machine it uses DejaVu instead of Noto. Should I open a backport pr for this?

I think so. But, would fontconfig for example suddenly change which font is used on the  endusers system? Like with this change, users of the plasma5 module will suddenly have Noto Sans Mono instead of the incorrect default of DejaVu? If that's so, then I'd say it wouldn't be suitable for backport.
