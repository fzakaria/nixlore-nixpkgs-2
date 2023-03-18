From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.genieai.chatgpt-vscode: init at 0.0.2
Date: Sat, 18 Mar 2023 11:27:47 +0000
Message-ID: <221830.rc1140998130@nixpkgs.nixlore.dev>
In-Reply-To: <221830.patch.89b4b811419f@nixpkgs.nixlore.dev>
References: <221830@nixpkgs.nixlore.dev> <221830.patch.89b4b811419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221830#discussion_r1140998130
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1313,6 +1313,18 @@ let
> [...]
> +      gencay.vscode-chatgpt = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscode-chatgpt";
> +          publisher = "gencay";
> +          version = "3.9.7";
> +          sha256 = "sha256-N99IcMH2WH2+ooQhAZh9W+Bx4GuElnAdVavNuGsinqA=";
> +        };
> +        meta = {

Please complete other meta fields. Including downloadPage and changelog.
