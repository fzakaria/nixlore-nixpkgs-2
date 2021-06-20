From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Sun, 20 Jun 2021 15:37:51 +0000
Message-ID: <126299.rc654952675@nixpkgs.nixlore.dev>
In-Reply-To: <126299.rc654950775@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.rc654950775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r654952675
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0vwpisyvsgmvrzp26hapghgqmm3fhrzrvdnmws00xc2q3fsij9qx";
> +  };
> +
> +  checkInputs = [
> +    bash
> +    go
> +    python39

Fixed
