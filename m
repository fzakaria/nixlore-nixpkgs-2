From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlfmt: init at 1.0.0
Date: Mon, 05 Jul 2021 18:38:10 +0000
Message-ID: <129250.rc664085742@nixpkgs.nixlore.dev>
In-Reply-To: <129250.patch.ed8502370fc2@nixpkgs.nixlore.dev>
References: <129250@nixpkgs.nixlore.dev> <129250.patch.ed8502370fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129250#discussion_r664085742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    if [ "$latest" != "${version}" ]; then
> +      nixpkgs="$(git rev-parse --show-toplevel)"
> +      nix_file="$nixpkgs/pkgs/development/beam-modules/erlfmt/default.nix"
> +      update-source-version erlfmt "$latest" --version-key=version --print-changes --file="$nix_file"
> +    else
> +      echo "erlfmt is already up-to-date"
> +    fi
> +  '';

```suggestion

```
nix-update should do the same.
