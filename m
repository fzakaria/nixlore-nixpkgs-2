From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Sat, 21 Oct 2023 11:10:50 +0000
Message-ID: <206472.rc1367711884@nixpkgs.nixlore.dev>
In-Reply-To: <206472.rc1367480184@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.rc1367480184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1367711884
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decker/package.nix b/pkgs/by-name/de/decker/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    patchShebangs ./scripts/*
> +  '';
> +
> +  buildPhase = ''
> +    make lilt
> +    make decker
> +    make docs
> +  '';

I didn't notice that. Thank you for looking out.
