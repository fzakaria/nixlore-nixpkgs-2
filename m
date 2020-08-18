From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Tue, 18 Aug 2020 17:13:35 +0000
Message-ID: <94537.rc472354379@nixpkgs.nixlore.dev>
In-Reply-To: <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r472354379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pyspread-app/wrap-pyspread.nix b/pkgs/applications/misc/pyspread-app/wrap-pyspread.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p "$out/share"
> +
> +    # Symlinking instead of copying to save space
> +    # Symlinking files and links
> +    # in ${pyspread}/lib/python*/site-packages/pyspread/share

${python.sitePackages}
