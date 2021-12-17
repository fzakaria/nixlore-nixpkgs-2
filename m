From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousai: Missing icons
Date: Fri, 17 Dec 2021 02:18:00 +0000
Message-ID: <150516.c996380345@nixpkgs.nixlore.dev>
In-Reply-To: <150516@nixpkgs.nixlore.dev>
References: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516#issuecomment-996380345
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay so we'll have to wait until "dark mode" is supported by libadwaita :)

No, libadwaita already supports dark style preference.

> Here's an other example about the missing icon set:

Actually it looks good to me. So I am not sure if adding `gnome.adwaita-icon-theme` to `buildInputs` of this package or your `environment.systemPackages` will be helpful.

https://user-images.githubusercontent.com/20080233/146477640-5bac0aec-bbb9-479c-8ffb-39835f89c19a.png
