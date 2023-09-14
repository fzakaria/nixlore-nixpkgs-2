From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ywsd: init at 0.13.1
Date: Thu, 14 Sep 2023 19:00:34 +0000
Message-ID: <255142.rc1326400411@nixpkgs.nixlore.dev>
In-Reply-To: <255142.patch.be498ef234bd@nixpkgs.nixlore.dev>
References: <255142@nixpkgs.nixlore.dev> <255142.patch.be498ef234bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255142#discussion_r1326400411
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ywsd/default.nix b/pkgs/development/python-modules/ywsd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "sqlalchemy";
> +        repo = "sqlalchemy";
> +        rev = "refs/tags/rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
> +        hash = "sha256-v7xHfN8we7BZ1eQwrQ/jMnlWgxsmrdYPsHpAFeS9Fhg=";
> +      };
> +      doCheck = false;
> +    }))

can you add a comment explaining why you are overriding this here?
