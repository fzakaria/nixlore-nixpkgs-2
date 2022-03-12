From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feroxbuster: init at 2.6.1
Date: Sat, 12 Mar 2022 14:49:31 +0000
Message-ID: <163518.rc825311179@nixpkgs.nixlore.dev>
In-Reply-To: <163518.rc823300079@nixpkgs.nixlore.dev>
References: <163518@nixpkgs.nixlore.dev> <163518.rc823300079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163518#discussion_r825311179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-RY9bFuALRaVXDrC0eIx0inPjRqNpRKNZf3mCrKIdGL8=";
> +  };
> +
> +  cargoSha256 = "sha256-0Zawlx/lhF7K8nOsHYKO84pnctVMpm3RfnAFCOltOqE=";
> +
> +  nativeBuildInputs = [
> +    perl

Thanks for the feedback, @zowoq.
