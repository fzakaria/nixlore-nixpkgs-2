From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] das: 0.3.6 -> 0.3.8
Date: Sun, 23 Jul 2023 04:59:02 +0000
Message-ID: <244968.rc1271381057@nixpkgs.nixlore.dev>
In-Reply-To: <244968.rc1271379500@nixpkgs.nixlore.dev>
References: <244968@nixpkgs.nixlore.dev> <244968.rc1271379500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244968#discussion_r1271381057
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/das/default.nix b/pkgs/tools/security/das/default.nix
> @@ -5,19 +5,20 @@
> [...]
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'networkx = "^2.8.4"' 'networkx = "*"'
> +      --replace 'networkx = "^2.8.4"' 'networkx = "*"' \
> +      --replace 'pandas = "^1.4.2"' 'pandas = "*"'
>    '';

Thank you for the super fast review!

I tried it and it doesn't seem to work here. I've heard on Matrix that this approach doesn't work on poetry projects for some reason, but I don't actually know why.
