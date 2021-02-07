From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] vscode-extensions: Update/add extensions
Date: Sun, 07 Feb 2021 02:09:47 +0000
Message-ID: <112230.rc571517011@nixpkgs.nixlore.dev>
In-Reply-To: <112230.patch.3a95e2a47e31@nixpkgs.nixlore.dev>
References: <112230@nixpkgs.nixlore.dev> <112230.patch.3a95e2a47e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112230#discussion_r571517011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -714,40 +745,69 @@ let
> [...]
>        xaver.clang-format = buildVscodeMarketplaceExtension {
>          mktplcRef = {
>            name = "clang-format";
>            publisher = "xaver";
>            version = "1.9.0";
> -          sha256 = "abd0ef9176eff864f278c548c944032b8f4d8ec97d9ac6e7383d60c92e258c2f";
> +          sha256 =
> +            "abd0ef9176eff864f278c548c944032b8f4d8ec97d9ac6e7383d60c92e258c2f";

```suggestion
          sha256 = "abd0ef9176eff864f278c548c944032b8f4d8ec97d9ac6e7383d60c92e258c2f";
```

nix-fmt is great but 80 line length is not great.
