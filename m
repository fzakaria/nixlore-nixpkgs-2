From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 09:20:55 +0000
Message-ID: <209941.rc1665411775@nixpkgs.nixlore.dev>
In-Reply-To: <209941.patch.f54ae4edc760@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.patch.f54ae4edc760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665411775
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -20,7 +23,7 @@ mkKdeDerivation {
>      (
>        substituteAll {
>          src = ./dependency-paths.patch;
> -        inherit mediainfo mlt;
> +        inherit mediainfo mlt glaxnimate;

This does nothing
