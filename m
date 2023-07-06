From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Thu, 06 Jul 2023 17:27:02 +0000
Message-ID: <234486.rc1254728544@nixpkgs.nixlore.dev>
In-Reply-To: <234486.rc1248861550@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.rc1248861550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1254728544
X-GitHub-Login: getchoo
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

oops! i must have been looking at 23.05 😆
