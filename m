From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Fri, 13 Aug 2021 14:04:44 +0000
Message-ID: <113185.rc688540537@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc679870027@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc679870027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r688540537
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/libreddit/default.nix b/pkgs/servers/libreddit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "libreddit";
> +  version = "0.10.1";

I have proposed the change here: https://github.com/NixOS/nixpkgs/pull/133773
