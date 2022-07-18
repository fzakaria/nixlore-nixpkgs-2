From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqldef: init at 0.12.7
Date: Mon, 18 Jul 2022 10:53:12 +0000
Message-ID: <158959.rc923229175@nixpkgs.nixlore.dev>
In-Reply-To: <158959.patch.2e6e25448f66@nixpkgs.nixlore.dev>
References: <158959@nixpkgs.nixlore.dev> <158959.patch.2e6e25448f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158959#discussion_r923229175
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqldef/default.nix b/pkgs/development/tools/sqldef/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-T8BhGO860G8mlvVzspR2XbHsWrVWYmsTW+tc86Bskr4=";
> +  };
> +
> +  vendorSha256 = "sha256-f7f7VGWu8PDZhb5FlqJRfR9zPutpmN3UYuKLxvh4RDE=";
> +
> +  doCheck = false;

Comment the reason why we skip tests.
