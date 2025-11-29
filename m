From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal: no sixel support
Date: Sat, 29 Nov 2025 22:00:07 +0000
Message-ID: <252845.c3591971172@nixpkgs.nixlore.dev>
In-Reply-To: <252845@nixpkgs.nixlore.dev>
References: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845#issuecomment-3591971172
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If upstream support is still lacking after being removed [...], we should request a change to https://arewesixelyet.com/ to mention it

https://github.com/smasher164/arewesixelyet/pull/35

The sixel code is still on the master branch of `vte`, but when they create a new release, they cherry pick the sixel removal commit (latest is https://gitlab.gnome.org/GNOME/vte/-/commit/b927b0c8444aed9574e773d77a839725cd07d687).

I added sixel support in #466395, but I don't see the images being displayed.
Pretty sure this is one of the reasons the option is removed in releases.

In case you still want to try that @bitcoinmeetups I left a one liner command in #466395.
