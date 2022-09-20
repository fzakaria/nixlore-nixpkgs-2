From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Tue, 20 Sep 2022 10:41:54 +0000
Message-ID: <188718.rc975188627@nixpkgs.nixlore.dev>
In-Reply-To: <188718.rc958869477@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.rc958869477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r975188627
X-GitHub-Login: wegank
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

Thanks! Set to `unfree`.
