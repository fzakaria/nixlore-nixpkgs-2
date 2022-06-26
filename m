From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: 0.8.3 -> 0.9.1
Date: Sun, 26 Jun 2022 14:01:05 +0000
Message-ID: <177545.c1166542201@nixpkgs.nixlore.dev>
In-Reply-To: <177545@nixpkgs.nixlore.dev>
References: <177545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177545#issuecomment-1166542201
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, well, one could save on the `pythonPackages.ldap` dependency.
It's also an optional dependency in the AUR package:
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=etebase-server#n29
