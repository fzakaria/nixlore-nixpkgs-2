From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghp-import: 0.5.5 -> 1.1.0
Date: Mon, 26 Apr 2021 22:49:22 +0000
Message-ID: <120794.rc620702493@nixpkgs.nixlore.dev>
In-Reply-To: <120794.patch.b35cbf454e2d@nixpkgs.nixlore.dev>
References: <120794@nixpkgs.nixlore.dev> <120794.patch.b35cbf454e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120794#discussion_r620702493
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  pythonImportsCheck = [ "ghp_import" ];
> +
> +  propagatedBuildInputs = [ dateutil ];
> +
> +  meta = with lib; {
> +    description = "Copy your docs directly to the gh-pages branch";
> +    homepage = "https://github.com/c-w/ghp-import";

Homepage changed b/c username appears to have changed. The old URL redirects here 🆗
