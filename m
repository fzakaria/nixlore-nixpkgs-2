From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rot8: init at 0.1.5
Date: Mon, 04 Sep 2023 23:30:51 +0000
Message-ID: <253177.rc1315230079@nixpkgs.nixlore.dev>
In-Reply-To: <253177.rc1314315679@nixpkgs.nixlore.dev>
References: <253177@nixpkgs.nixlore.dev> <253177.rc1314315679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253177#discussion_r1315230079
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rot8/default.nix b/pkgs/tools/misc/rot8/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rot8";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "efernau";
> +    repo = pname;
> +    rev = "7ed926f6d94a999cd2cb702af9f3de0f566095b1";

Ah, good thinking! I added your suggestion. Appreciate you taking the time to figure that out, I can see how it will make future updates a bit easier.
