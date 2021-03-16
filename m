From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: unstable-2020-12-08 -> 0.19.1
Date: Tue, 16 Mar 2021 15:20:54 +0000
Message-ID: <116517.rc595274447@nixpkgs.nixlore.dev>
In-Reply-To: <116517.rc595238868@nixpkgs.nixlore.dev>
References: <116517@nixpkgs.nixlore.dev> <116517.rc595238868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116517#discussion_r595274447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -1,48 +1,114 @@
> [...]
> +, opencascade-occt
> +, pivy
> +, pkg-config
> +, pycollada
> +, pyside2
> +, pyside2-tools
> +, python
> +, python3Packages

P.S.: is it expected that it does not build locally in my machine? It was hanging...
