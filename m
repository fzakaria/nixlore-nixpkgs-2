From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Thu, 05 Sep 2024 15:28:58 +0000
Message-ID: <235147.c2332018846@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2332018846
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch works for me too.

However, applying this patch and adding nginx to the `pixelfed` group amounts to saying that everything that Pixelfed flags as “private” should be available to the whole web.

Instead, I feel Pixelfed private medias should be served by Pixelfed after proper authentication, and not by nginx. Public medias could still be served by nginx. Isn't it then an upstream issue that Pixelfed flags as private medias that are in fact public?
