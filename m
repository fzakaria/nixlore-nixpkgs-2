From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousai: Missing icons
Date: Mon, 13 Dec 2021 17:30:13 +0000
Message-ID: <150516.c992706579@nixpkgs.nixlore.dev>
In-Reply-To: <150516@nixpkgs.nixlore.dev>
References: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516#issuecomment-992706579
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think libadwaita "hardcodes" the theme, so no matter what theme you are using, Adwaita-dark, Numix, Arc, ... mousai will always use Adwaita. As soon as more GNOME apps are ported to libadwaita, I guess they will have the same behavior too.

To check if an app shipped by nixpkgs has been ported to libadwaita, maybe just check whether `libadwaita` is presented in `buildInputs`.

https://blogs.gnome.org/alatiera/2021/09/18/the-truth-they-are-not-telling-you-about-themes/
