From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09: Caddy module broken with pkgs.caddy1
Date: Thu, 18 Feb 2021 00:27:08 +0000
Message-ID: <105372.c780944760@nixpkgs.nixlore.dev>
In-Reply-To: <105372@nixpkgs.nixlore.dev>
References: <105372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105372#issuecomment-780944760
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caddy 1 is not supported anymore and was removed in https://github.com/NixOS/nixpkgs/pull/99371.

So it does not make sense to create a workaround for this.

We should remove caddy1 even from 20.09, since it's not supported and a security risk.

(migrating the config to caddy2 is a bit of work)
