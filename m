From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Thu, 08 Apr 2021 14:28:11 +0000
Message-ID: <116544.rc609762190@nixpkgs.nixlore.dev>
In-Reply-To: <116544.r631466345@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.r631466345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r609762190
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
> @@ -4,6 +4,7 @@
>  , systemd, libGL, libX11
>  , xwayland ? null
>  , nixosTests
> +, fetchpatch

Nitpick but could you drop this leftover if you don't mind?
