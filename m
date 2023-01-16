From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-epub-thumbnailer: init at 1.7
Date: Mon, 16 Jan 2023 20:39:10 +0000
Message-ID: <211138.c1384529978@nixpkgs.nixlore.dev>
In-Reply-To: <211138@nixpkgs.nixlore.dev>
References: <211138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211138#issuecomment-1384529978
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the changes as per @jtojnar described. Only unsure about the addition of the `librsvg` dependency, as generation of `.svg` files work correctly without it, and it is not listed in the meson file as a dependency.
