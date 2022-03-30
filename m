From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 01:17:59 +0000
Message-ID: <166081.rc838029227@nixpkgs.nixlore.dev>
In-Reply-To: <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838029227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  xash3d = fetchgit {
> +    url = "https://github.com/FWGS/xash3d";
> +    sha256 = "08gd84aalwb4asi1ly6rly9a9s449blqfp0qwv11akglklgd482w";
> +  };
> +
> +  hlsdk = fetchgit {
> +    url = "https://github.com/FWGS/hlsdk-xash3d";
> +    sha256 = "05xz7y7qax9nkkq1b7h7llqmjqrsysw88ni5adihpc2dgr8b9wnr";

Please use fetchFromGitHub.
