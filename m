From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprsome: init at 0.1.11
Date: Thu, 21 Mar 2024 20:34:20 +0000
Message-ID: <259495.rc1534641163@nixpkgs.nixlore.dev>
In-Reply-To: <259495.patch.d671df5d9a73@nixpkgs.nixlore.dev>
References: <259495@nixpkgs.nixlore.dev> <259495.patch.d671df5d9a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259495#discussion_r1534641163
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprsome/default.nix b/pkgs/applications/window-managers/hyprwm/hyprsome/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprsome";
> +  version = "0.1.11";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-xNbBrLbyAbqb2PanlCD14TTkckHDwCFAX2iMQJWI/yk=";
> +  };

I think it's better to use fetchFromGitHub here
