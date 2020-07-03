From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-subtitles: package request
Date: Fri, 03 Jul 2020 17:29:49 +0000
Message-ID: <92176.c653630675@nixpkgs.nixlore.dev>
In-Reply-To: <92176@nixpkgs.nixlore.dev>
References: <92176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92176#issuecomment-653630675
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I shortly looked at packaging this, but it seems it requires gtk-sharp3 >= 2.99.2 which is broken in NixOS since 2018. If you want to have this packaged, gtk-sharp3 needs to be fixed in NixOS first.

https://github.com/NixOS/nixpkgs/blob/62501ed497b257f83181933f54c786d5e950ea9a/pkgs/development/libraries/gtk-sharp/3.0.nix#L50
