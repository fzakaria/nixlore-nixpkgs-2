From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Mon, 22 May 2023 11:20:47 +0000
Message-ID: <220888.rc1200375050@nixpkgs.nixlore.dev>
In-Reply-To: <220888.rc1141512319@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.rc1141512319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1200375050
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/engines/bleed/default.nix b/pkgs/games/openra/engines/bleed/default.nix
> @@ -0,0 +1,14 @@
> +{ fetchFromGitHub }:
> +
> +rec {
> +  name = "bleed";
> +  version = "20230318";

Notice the meta section is filled out, in the `build-engine.nix`
