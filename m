From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not Uninstall Gnome-Tour
Date: Fri, 08 Jul 2022 02:18:19 +0000
Message-ID: <180503.c1178464624@nixpkgs.nixlore.dev>
In-Reply-To: <180503@nixpkgs.nixlore.dev>
References: <180503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180503#issuecomment-1178464624
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works.

`  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome.yelp
  ];`
