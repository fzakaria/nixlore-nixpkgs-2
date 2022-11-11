From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Fri, 11 Nov 2022 13:04:18 +0000
Message-ID: <197188.c1311674619@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1311674619
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One difference might be the lack of icon cache on NixOS when not using X server.  Could you try enabling [`gtk.iconCache.enable`](https://github.com/NixOS/nixpkgs/blob/d44a146cc1c6cf91547f4788610a1ded3c4e45d5/nixos/modules/config/gtk/gtk-icon-cache.nix#L6) NixOS option? Also make sure that the icons are installed using `environment.systemPackages` otherwise it might not work.
