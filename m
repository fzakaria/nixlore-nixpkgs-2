From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] as-tree: init at 0.12.0
Date: Fri, 14 Aug 2020 12:59:47 +0000
Message-ID: <94074.rc470608225@nixpkgs.nixlore.dev>
In-Reply-To: <94074.rc463921318@nixpkgs.nixlore.dev>
References: <94074@nixpkgs.nixlore.dev> <94074.rc463921318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94074#discussion_r470608225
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

Possibly: I saw that commit also, but I wanted to stick to the tagged release commit. Ideally, I suppose, upstream would have a 0.12.1 release to fix this. I'm new to packaging Rust applications for Nix. Perhaps the ideal middle ground is to change the patch so it only fixes the wrong version of as-tree, and leaves the other crates as-is?
