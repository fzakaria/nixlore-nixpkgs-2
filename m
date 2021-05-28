From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: restored config patch interface
Date: Fri, 28 May 2021 18:23:43 +0000
Message-ID: <124776.c850591609@nixpkgs.nixlore.dev>
In-Reply-To: <124776@nixpkgs.nixlore.dev>
References: <124776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124776#issuecomment-850591609
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its not defined in the dwm module because it alters the dwm package not the dwm module.

There's no reason the dwm module couldn't override it's dwm with the patches defined in an option in the module.
Similar to how home-manager wraps plugins into neovim/firefox for you once set using their plugins option

Or it could expose the package to be overriden like many home-manager modules such as dwm-status, rofi, and polybar etc

> Other packages use this pattern too, see retroarch.

There's only around 33 packages using this pattern to configure themselves and only around 3 of those have been added within the last year.

The more standard nix method is to use overrides (and  where necessary overlays)


---

Either way thanks for adding the comment and for adding yourself as a maintainer 🙂👍
