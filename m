From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.0.0.alpha.3 -> 1.0.0.alpha.4
Date: Wed, 22 Dec 2021 18:05:06 +0000
Message-ID: <151757.c999768041@nixpkgs.nixlore.dev>
In-Reply-To: <151757@nixpkgs.nixlore.dev>
References: <151757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151757#issuecomment-999768041
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [news](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/1.0.0.alpha.4/NEWS) some API breaks so perhaps we should check the apps at runtime. Depending on how fast the apps update, we might have to start to support wider range of versions at the same time [like we do with Vala](https://github.com/NixOS/nixpkgs/blob/edabc5267d3a872eea9d619964bf22b1e61fa440/pkgs/development/compilers/vala/default.nix#L100-L122).
