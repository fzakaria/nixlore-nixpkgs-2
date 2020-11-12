From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 12 Nov 2020 12:59:41 +0000
Message-ID: <98176.c726062564@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-726062564
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding `char-drm rw`? It is not exactly specified in the `systemd.resource-control` man page, but I think by default adding a device in it makes it read-only.
