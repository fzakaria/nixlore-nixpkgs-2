From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sun, 06 Aug 2023 04:26:38 +0000
Message-ID: <240139.rc1285150541@nixpkgs.nixlore.dev>
In-Reply-To: <240139.rc1285130014@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.rc1285130014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285150541
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "glamoroustoolkit";
> +  version = "0.7.2";
> +
> +  src = fetchzip {
> +    url = "https://github.com/feenkcom/gtoolkit-vm/releases/download/${finalAttrs.version}/GlamorousToolkit-x86_64-unknown-linux-gnu.zip";

Good pickup, thanks!
