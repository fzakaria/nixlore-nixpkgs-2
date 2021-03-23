From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamehub: init at 0.16.0-1
Date: Tue, 23 Mar 2021 02:00:58 +0000
Message-ID: <99957.rc599193130@nixpkgs.nixlore.dev>
In-Reply-To: <99957.rc598352579@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev> <99957.rc598352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957#discussion_r599193130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    desktop-file-utils wrapGAppsHook
> +
> +  ];
> +  propagatedBuildInputs = [
> +    glib gtk3 libgee libsoup
> +    json-glib sqlite webkitgtk libmanette libXtst
> +  ];
> +  meta = with stdenv.lib;{

Thsi is important as it fixes the CI.
