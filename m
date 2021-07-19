From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-template: 0.1.1 -> 0.1.4
Date: Mon, 19 Jul 2021 22:11:32 +0000
Message-ID: <130580.rc672666623@nixpkgs.nixlore.dev>
In-Reply-To: <130580.patch.11abee4d8f3f@nixpkgs.nixlore.dev>
References: <130580@nixpkgs.nixlore.dev> <130580.patch.11abee4d8f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130580#discussion_r672666623
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-template/default.nix b/pkgs/tools/package-management/nix-template/default.nix
> @@ -8,25 +9,35 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "nix-template";
> -  version = "0.1.1";
> +  version = "0.1.4";
>  
>    src = fetchFromGitHub {
> +    name = "${pname}-${version}-src";

why this?
