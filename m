From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swayhide: init at 0.2.1
Date: Fri, 18 Nov 2022 19:17:39 +0000
Message-ID: <201793.rc1026796563@nixpkgs.nixlore.dev>
In-Reply-To: <201793.patch.f459b8c2ef74@nixpkgs.nixlore.dev>
References: <201793@nixpkgs.nixlore.dev> <201793.patch.f459b8c2ef74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201793#discussion_r1026796563
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/swayhide.nix b/pkgs/applications/window-managers/sway/swayhide.nix
> @@ -0,0 +1,28 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "swayhide";
> +  version = "v0.2.1";

This shouldn't have a v prefix. In fact I don't understand how your fetchFromGitHub works since it's also prepending a "v"...
