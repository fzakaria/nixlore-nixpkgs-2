From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vsc-leetcode-cli: use buildNpmPackage
Date: Fri, 01 Sep 2023 02:40:05 +0000
Message-ID: <252441.rc1312473000@nixpkgs.nixlore.dev>
In-Reply-To: <252441.rc1312344308@nixpkgs.nixlore.dev>
References: <252441@nixpkgs.nixlore.dev> <252441.rc1312344308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252441#discussion_r1312473000
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vsc-leetcode-cli/default.nix b/pkgs/tools/misc/vsc-leetcode-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "A CLI tool for leetcode.com";
> +    homepage = "https://github.com/leetcode-tools/leetcode-cli#readme";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cpcloud ];

https://github.com/NixOS/nixpkgs/pull/119246
