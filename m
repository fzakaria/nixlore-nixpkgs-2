From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] variety: fixed GLib-GIO-ERROR error
Date: Fri, 04 Jun 2021 15:04:57 +0000
Message-ID: <125660.rc645645040@nixpkgs.nixlore.dev>
In-Reply-To: <125660.patch.cf69e3dc605b@nixpkgs.nixlore.dev>
References: <125660@nixpkgs.nixlore.dev> <125660.patch.cf69e3dc605b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125660#discussion_r645645040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/variety/default.nix b/pkgs/applications/misc/variety/default.nix
> @@ -10,6 +10,7 @@
>  , hicolor-icon-theme
>  , librsvg
>  , wrapGAppsHook
> +, makeWrapper
>  }:
>  
>  with python37Packages;

Can we use python3 here?
