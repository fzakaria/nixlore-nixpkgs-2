From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Thu, 09 Dec 2021 08:51:59 +0000
Message-ID: <144779.c989639152@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-989639152
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is not run at all when $DESTDIR is used, and nix is a package manager. Package managers traditionally use $DESTDIR because that's a fundamental part of building packages. So that should have sidestepped the problem, What is Nix doing here?

Couldn't we set $DESTDIR anyways, even if it's not strictly needed?
