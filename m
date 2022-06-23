From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packaged jonaburgs picom fork
Date: Thu, 23 Jun 2022 10:39:49 +0000
Message-ID: <176610.rc904867818@nixpkgs.nixlore.dev>
In-Reply-To: <176610.rc894446519@nixpkgs.nixlore.dev>
References: <176610@nixpkgs.nixlore.dev> <176610.rc894446519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176610#discussion_r904867818
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-jonaburg.nix b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
> @@ -0,0 +1,13 @@
> +{ picom, lib, fetchFromGitHub }:
> +
> +picom.overrideAttrs (oldAttrs: rec {

Resolving since it turns out this is an older pattern that is just less commonly used, and we're overriding a lot of things and passing all of them through would be mostly counterproductive.
