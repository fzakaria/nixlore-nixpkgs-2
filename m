From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Sat, 01 Jul 2023 14:31:37 +0000
Message-ID: <234486.rc1248861550@nixpkgs.nixlore.dev>
In-Reply-To: <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1248861550
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      repo = "blueprint-compiler";
> +      rev = "v${version}";
> +      hash = "sha256-3lj9BMN5aNujbhhZjObdTOCQfH5ERQCgGqIAw5eZIQc=";
> +    };
> +
> +    doCheck = false;
> +  });
> +in

blueprint-compiler is already updated to v0.8.1. You can delete this.
