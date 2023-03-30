From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Thu, 30 Mar 2023 05:40:42 +0000
Message-ID: <216737.c1489729744@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1489729744
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot set wallpaper in budgie-control-center (`cc-background-chooser-WARNING **: 13:30:46.767: could not general thumbnail file:///home/bobby285271/xxxx.png (image/png) Could not find thumbnailer for mime-type 'image/png'`). Did you remove [those support](https://github.com/NixOS/nixpkgs/blob/e608c90a1cf381dde6ac9e0f085337150f2af3e2/pkgs/desktops/gnome/core/gnome-control-center/default.nix#L157) by accident?

Otherwise with a brief testing this looks okay to me.
