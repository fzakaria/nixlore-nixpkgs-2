From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix cross
Date: Fri, 27 Nov 2020 11:01:45 +0000
Message-ID: <105103.rc531532644@nixpkgs.nixlore.dev>
In-Reply-To: <105103.patch.f9e945e0c37e@nixpkgs.nixlore.dev>
References: <105103@nixpkgs.nixlore.dev> <105103.patch.f9e945e0c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105103#discussion_r531532644
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -1,17 +1,32 @@
> [...]
> +, fetchpatch
> +, meson
> +, pkgconfig
> +, substituteAll
> +, ninja
> +, libffi
> +, libxml2
> +, wayland

Personally, I don't like this style but I get the reasons.
