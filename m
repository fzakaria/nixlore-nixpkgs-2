From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Tue, 25 Jul 2023 08:41:23 +0000
Message-ID: <244647.rc1273202061@nixpkgs.nixlore.dev>
In-Reply-To: <244647.rc1273191999@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.rc1273191999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1273202061
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, lib
> +, libadwaita
> +, python3Packages
> +, python3
> +, wrapGAppsHook4
> +}:
> +let
> +  latinmodern-math = fetchzip {

Oh, I just didn't find it because I was looking for `latinmodern`, but it turns out that the package name is `lmmath`.
