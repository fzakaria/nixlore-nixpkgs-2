From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousai: 0.4.2 -> 0.5.2
Date: Sun, 10 Oct 2021 16:23:09 +0000
Message-ID: <134155.c939510888@nixpkgs.nixlore.dev>
In-Reply-To: <134155@nixpkgs.nixlore.dev>
References: <134155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134155#issuecomment-939510888
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After the [GNOME 41 PR](https://github.com/NixOS/nixpkgs/pull/139144) merges, I think we can try upgrade libadwaita to [1.0.0.alpha.3](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/main/NEWS) (as it [needs GTK 4.4](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/42051c3bb697f006d5a6d112eec37279c6835c85/src/meson.build#L198)) and try this again.

I already have a branch locally that updates libadwaita and is based on said PR. However, I haven't figured out the `checkPhase` either.
