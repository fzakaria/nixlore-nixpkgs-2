From: "JoshStrobl" <JoshStrobl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 07:48:38 +0000
Message-ID: <216737.c1434254979@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1434254979
X-GitHub-Login: JoshStrobl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test budgie
> 
> VM starts. This is much more vanilla than my last try on [budgie-nix](https://github.com/FedericoSchonborn/budgie-nix) flake, I will try to do some comparison laughing Do you have a preference (on the defaults) here? (since looks like upstream does not like e.g. Adwaita [gtk theme](https://github.com/BuddiesOfBudgie/budgie-desktop/commit/fa28f74728fb81e9de9b0a548799f7e22ff97c70) and [icon theme](https://github.com/BuddiesOfBudgie/budgie-desktop/commit/27b944769ada26e4d8c60252a4602f7b15b2688f))

My recommendation for the defaults are Papirus Icon Theme and either Materia GTK Theme (mind you that Materia is not maintained) or Pocillo, with built-in theme enabled (this is the default). Both Fedora Budgie Spin and the respective Fedora budgie-desktop-defaults package, as well as Solus, use Papirus + Materia. Ubuntu Budgie uses Pocillo for the mix between Arc GTK Theme color palette and Materia Design components, with their Pocillo Icon Theme (mix of Moka and Faba).
