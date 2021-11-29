From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix static build
Date: Mon, 29 Nov 2021 23:38:46 +0000
Message-ID: <147600.c982132862@nixpkgs.nixlore.dev>
In-Reply-To: <147600@nixpkgs.nixlore.dev>
References: <147600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147600#issuecomment-982132862
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't much like the idea of patching Meson for this — I think this would be better implemented using our existing pkg-config wrapper, since then it would fix non-Meson builds as well.  I've opened #147958 to demonstrate this approach, and would be grateful for your input.
