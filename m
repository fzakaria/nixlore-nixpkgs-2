From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: init at 0.2.0
Date: Tue, 26 Oct 2021 21:05:49 +0000
Message-ID: <143037.rc736921699@nixpkgs.nixlore.dev>
In-Reply-To: <143037.rc736870903@nixpkgs.nixlore.dev>
References: <143037@nixpkgs.nixlore.dev> <143037.rc736870903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143037#discussion_r736921699
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, gtk3
> +, withWayland ? false

I tried having both backends, but it doesn't build
