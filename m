From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: init at 0.10.0
Date: Fri, 04 Nov 2022 18:31:24 +0000
Message-ID: <199546.rc1014341633@nixpkgs.nixlore.dev>
In-Reply-To: <199546@nixpkgs.nixlore.dev>
References: <199546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199546#discussion_r1014341633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,71 @@
> +{
> +  pkgs,
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  enable-csd ? true,

What does csd stands for?
