From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] as-tree: init at 0.12.0
Date: Thu, 17 Sep 2020 11:30:09 +0000
Message-ID: <94074.rc490170405@nixpkgs.nixlore.dev>
In-Reply-To: <94074.rc463921318@nixpkgs.nixlore.dev>
References: <94074@nixpkgs.nixlore.dev> <94074.rc463921318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94074#discussion_r490170405
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/as-tree/default.nix b/pkgs/tools/misc/as-tree/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "jez";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0c0g32pkyhyvqpgvzlw9244c80npq6s8mxy3may7q4qyd7hi3dz5";
> +  };
> +
> +  cargoSha256 = "0g3x76l251g82jrd194whdsfxzlg45bhr1y6bjjfc79viz9mrr87";
> +  cargoPatches = [ ./cargo-lock.patch ];

I have added an explanatory comment and reduced the patch to only update the version of as-tree itself
