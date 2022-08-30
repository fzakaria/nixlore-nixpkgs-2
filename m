From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Tue, 30 Aug 2022 19:52:12 +0000
Message-ID: <188718.rc958871626@nixpkgs.nixlore.dev>
In-Reply-To: <188718.rc958869477@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.rc958869477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r958871626
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pagsuite/default.nix b/pkgs/applications/science/math/pagsuite/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    gmp
> +    scalp
> +  ];
> +
> +  enableParallelBuilding = false;
> +
> +  meta = with lib; {

The developer didn't provide the license so we must assume that it's unfree, and `unfree` is set by default in `meta`. Do we really need to explicitly specify it?
