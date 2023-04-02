From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 22.11 -> 23.03
Date: Sun, 02 Apr 2023 22:49:29 +0000
Message-ID: <224397.rc1155387112@nixpkgs.nixlore.dev>
In-Reply-To: <224397.patch.64494fba185e@nixpkgs.nixlore.dev>
References: <224397@nixpkgs.nixlore.dev> <224397.patch.64494fba185e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224397#discussion_r1155387112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -2,17 +2,25 @@
> [...]
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";
> +    outputHashes = {
> +      "tree-sitter-0.20.9" = "sha256-/PaFaASOT0Z8FpipX5uiRCjnv1kyZtg4B9+TnHA0yTY=";
> +    };
> +  };
> +
> +  cargoSha256 = "sha256-+KnBQA7gYLu2O/5vbY5cdEj9hni0Cn3cWPYswBi4934=";

```suggestion
  cargoHash = "sha256-+KnBQA7gYLu2O/5vbY5cdEj9hni0Cn3cWPYswBi4934=";
```
