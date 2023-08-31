From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.stylelint: use buildNpmPackage
Date: Thu, 31 Aug 2023 14:40:53 +0000
Message-ID: <252461.rc1311740757@nixpkgs.nixlore.dev>
In-Reply-To: <252461.patch.db661a558ae8@nixpkgs.nixlore.dev>
References: <252461@nixpkgs.nixlore.dev> <252461.patch.db661a558ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252461#discussion_r1311740757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/stylelint/default.nix b/pkgs/development/tools/analysis/stylelint/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "CSS linter";
> +    homepage = "https://stylelint.io";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ SuperSandro2000 ];

Since I just need to lookup what stylelint is, I don't think I should be written here.
