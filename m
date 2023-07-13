From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Thu, 13 Jul 2023 15:22:49 +0000
Message-ID: <242681.rc1262721933@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1262708766@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1262708766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1262721933
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,63 @@
> +{ lib
> +, fetchFromGitHub
> +, callPackage
> +, crystal
> +, libadwaita
> +, gtk3

I should probably fix this upstream but gtk4 provides `gtk4-update-icon-cache`
