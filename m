From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: dontPatchElf = true
Date: Sun, 20 Jun 2021 14:31:44 +0000
Message-ID: <127565.rc654944263@nixpkgs.nixlore.dev>
In-Reply-To: <127565.patch.56e72223d9f7@nixpkgs.nixlore.dev>
References: <127565@nixpkgs.nixlore.dev> <127565.patch.56e72223d9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127565#discussion_r654944263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mosml/default.nix b/pkgs/development/compilers/mosml/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>  
>    setSourceRoot = ''export sourceRoot="$(echo */src)"'';
>  
> +  dontPatchELF = true;

Please add a comment why this is needed.
