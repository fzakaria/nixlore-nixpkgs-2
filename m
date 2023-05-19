From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-i18n-helpers: init 0.1.0
Date: Fri, 19 May 2023 15:05:55 +0000
Message-ID: <232486.rc1199072423@nixpkgs.nixlore.dev>
In-Reply-To: <232486.patch.bd1519efc9bb@nixpkgs.nixlore.dev>
References: <232486@nixpkgs.nixlore.dev> <232486.patch.bd1519efc9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232486#discussion_r1199072423
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-i18n-helpers/default.nix b/pkgs/tools/text/mdbook-i18n-helpers/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  cargoHash = "sha256-cAuKQm0RZx3VRmLIL3WShsOlZMd6szI7cd9A0A4o8x8=";
> +
> +  meta = with lib; {
> +    description = "Helpers for a mdbook i18n workflow based on Gettext";
> +    homepage = "https://github.com/google/mdbook-i18n-helpers";
> +    changelog = "https://github.com/google/mdbook-i18n-helpers/releases/tag/${version}";
> +    license = [ licenses.asl20 ];

```suggestion
    license = licenses.asl20;
```
It is better not to use a list as the license is one.
