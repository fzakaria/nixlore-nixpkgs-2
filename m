From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Sun, 13 Jun 2021 13:45:56 +0000
Message-ID: <126208.rc650529109@nixpkgs.nixlore.dev>
In-Reply-To: <126208.rc648745616@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.rc648745616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r650529109
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-XyXlzm+fJyW+wg7XRealIvse+eO5AZw/6qprkq9ORV0=";
> +  };
> +
> +  cargoSha256 = "sha256-Gm5ZEFATsHyzL/yVrXZb/neGcTdrSq55rfma4pxM2XA=";
> +

I tagged `0.2.0` today that should build fine.
