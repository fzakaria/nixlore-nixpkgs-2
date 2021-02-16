From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Tue, 16 Feb 2021 19:20:36 +0000
Message-ID: <113228.rc577076032@nixpkgs.nixlore.dev>
In-Reply-To: <113228.rc576587802@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev> <113228.rc576587802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#discussion_r577076032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, cairo
> +, gdk-pixbuf
> +, glib
> +, gtk2-x11
> +, libX11
> +, pango
> +
> +, hamlib

Over time this will bitrot anyway and be combined. There is no need to separate them because we will notice if something is missing and hammering will notice if something is to much.
