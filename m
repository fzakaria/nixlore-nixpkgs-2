From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Sun, 08 Oct 2023 05:30:01 +0000
Message-ID: <233892.rc1349629429@nixpkgs.nixlore.dev>
In-Reply-To: <233892@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1349629429
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-ev/default.nix b/pkgs/development/libraries/hare-ev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hare-ev";
> +  version = "unstable-2022-12-29";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~sircmpwn";
> +    repo = pname;
> +    rev = "c585f01f4d13a25edb62477c07fdf32451417fee";

this can be bumped up to 680e7e93732401e310cbcf597e4a8c1d6079e607
