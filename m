From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Sat, 23 Jan 2021 12:22:27 +0000
Message-ID: <110553.rc563146487@nixpkgs.nixlore.dev>
In-Reply-To: <110553.patch.627314541dee@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev> <110553.patch.627314541dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553#discussion_r563146487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/myint/rstcheck";
> +    description = "Checks syntax of reStructuredText and code blocks nested within it";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ cemguresci ];
> +  };
> +}

Missing final new line.
