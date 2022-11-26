From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: init at 1.0.0
Date: Sat, 26 Nov 2022 10:53:25 +0000
Message-ID: <203020.rc1032771618@nixpkgs.nixlore.dev>
In-Reply-To: <203020.patch.cab38be5a2a8@nixpkgs.nixlore.dev>
References: <203020@nixpkgs.nixlore.dev> <203020.patch.cab38be5a2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203020#discussion_r1032771618
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/portmaster/default.nix b/pkgs/applications/networking/portmaster/default.nix
> @@ -0,0 +1,27 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib

Nit: `lib` goes first
