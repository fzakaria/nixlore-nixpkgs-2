From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripdrag: make gtk theming function properly by adding wrapGAppsHook
Date: Tue, 25 Jul 2023 13:27:39 +0000
Message-ID: <245284.rc1273546199@nixpkgs.nixlore.dev>
In-Reply-To: <245284.patch.0033cb9568a2@nixpkgs.nixlore.dev>
References: <245284@nixpkgs.nixlore.dev> <245284.patch.0033cb9568a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245284#discussion_r1273546199
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ripdrag/default.nix b/pkgs/tools/misc/ripdrag/default.nix
> @@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-C2I26E/dd18A4DDgOYGR8aS1RBrrNUwaXI4ZJHcrKy0=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
```
