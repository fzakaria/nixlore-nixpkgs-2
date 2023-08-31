From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.stylelint: use buildNpmPackage
Date: Thu, 31 Aug 2023 19:09:25 +0000
Message-ID: <252461.rc1312094958@nixpkgs.nixlore.dev>
In-Reply-To: <252461.rc1311740757@nixpkgs.nixlore.dev>
References: <252461@nixpkgs.nixlore.dev> <252461.rc1311740757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252461#discussion_r1312094958
X-GitHub-Login: Lord-Valen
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

You authored the initial PR (https://github.com/NixOS/nixpkgs/pull/105192) so I figured you might be an appropriate maintainer, hence my requesting you for a review. Maybe @alypeng?
