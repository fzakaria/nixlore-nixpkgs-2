From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrgen: fix darwin build
Date: Wed, 05 Oct 2022 08:54:24 +0000
Message-ID: <194552.rc987688684@nixpkgs.nixlore.dev>
In-Reply-To: <194552.patch.e98d79062d4b@nixpkgs.nixlore.dev>
References: <194552@nixpkgs.nixlore.dev> <194552.patch.e98d79062d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194552#discussion_r987688684
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adrgen/default.nix b/pkgs/tools/misc/adrgen/default.nix
> @@ -11,12 +12,21 @@ buildGoModule rec {
>  
>    src = fetchFromGitHub {
>      owner = "asiermarques";
> -    repo = "adrgen";
> +    repo = pname;

I'd prefer for this to stay as it was before, its nicer to read IMO.
