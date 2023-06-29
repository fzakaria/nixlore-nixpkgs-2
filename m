From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fallout2-ce: init at 1.2.0
Date: Thu, 29 Jun 2023 13:56:32 +0000
Message-ID: <239451.rc1246659452@nixpkgs.nixlore.dev>
In-Reply-To: <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev> <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451#discussion_r1246659452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexbatalov";
> +    repo = "fallout2-ce";
> +    rev = "v${finalAttr.version}";
> +    hash = "sha256-+N4jhmxBX6z48kaU0jm90OKhguHlggT3OF9uuyY0EV0=";
> +  };
> +
> +  fpattern = fetchFromGitHub {

This should be in a let in. Why not package fpattern?
