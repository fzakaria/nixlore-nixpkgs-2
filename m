From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig_210: remove
Date: Sat, 11 Jul 2020 14:10:06 +0000
Message-ID: <92919.c657068943@nixpkgs.nixlore.dev>
In-Reply-To: <92919@nixpkgs.nixlore.dev>
References: <92919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92919#issuecomment-657068943
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Urgh, just took a closer look - in `fontconfig-conf` we use `$out/etc/fonts/conf.d` for the old version, and `$out/etc/fonts/${latestVersion}/conf.d` for the more recent version… Shouldn't it be the other way around?

If there's any issue see here so we can fix them in one go https://github.com/NixOS/nixpkgs/pull/73795
