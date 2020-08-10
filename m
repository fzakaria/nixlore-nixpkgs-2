From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generic: init at v0.1
Date: Mon, 10 Aug 2020 15:07:10 +0000
Message-ID: <95059.rc467970508@nixpkgs.nixlore.dev>
In-Reply-To: <95059.rc467935202@nixpkgs.nixlore.dev>
References: <95059@nixpkgs.nixlore.dev> <95059.rc467935202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95059#discussion_r467970508
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generic/default.nix b/pkgs/development/libraries/agda/generic/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "121121rg3daaqp91845fbyws6g28hyj1ywmh12n54r3nicb35g5q";
> +  };
> +
> +  buildInputs = [
> +    standard-library
> +  ];
> +
> +  preBuild = ''

Ok, so let's touch this again when there is another library where this trick comes in handy.
