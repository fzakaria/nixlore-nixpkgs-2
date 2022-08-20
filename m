From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-slick-greeter breaks my nixosConfiguration
Date: Sat, 20 Aug 2022 08:33:47 +0000
Message-ID: <187561.c1221258879@nixpkgs.nixlore.dev>
In-Reply-To: <187561@nixpkgs.nixlore.dev>
References: <187561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187561#issuecomment-1221258879
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I know what you mean, sorry for that! (I started the work from the gtk-greeter module and forget that `services.xserver.displayManager.lightdm.greeters.gtk.enable` is enabled by default).
