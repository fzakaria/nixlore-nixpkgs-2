From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: init at unstable-2021-12-02
Date: Wed, 08 Dec 2021 02:39:59 +0000
Message-ID: <149501.rc764507462@nixpkgs.nixlore.dev>
In-Reply-To: <149501.rc764506439@nixpkgs.nixlore.dev>
References: <149501@nixpkgs.nixlore.dev> <149501.rc764506439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149501#discussion_r764507462
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    stripRoot = false;
> +  }).overrideAttrs (old: {
> +    nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
> +  });
> +in
> +stdenv.mkDerivation rec {
> +  pname = "SpaceCadetPinball";
> +  version = "389122182e34f9b37d5476b797bb7b7b4d217f51";

BTW, commit https://github.com/k4zmu2a/SpaceCadetPinball/commit/de13d4e326b2dfa8e6dfb59815c0a8b9657f942d adds a Linux desktop file and https://github.com/k4zmu2a/SpaceCadetPinball/commit/389122182e34f9b37d5476b797bb7b7b4d217f51 (the current last commit) fixes a typo, so I think they're better commits to pick up.
