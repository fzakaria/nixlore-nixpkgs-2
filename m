From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.msldap: 0.5.6 -> 0.5.7, python311Packages.aiosmb: 0.4.7 -> 0.4.8
Date: Fri, 06 Oct 2023 09:14:03 +0000
Message-ID: <259330.rc1348458703@nixpkgs.nixlore.dev>
In-Reply-To: <259330.patch.326cbfedfca2@nixpkgs.nixlore.dev>
References: <259330@nixpkgs.nixlore.dev> <259330.patch.326cbfedfca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259330#discussion_r1348458703
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosmb/default.nix b/pkgs/development/python-modules/aiosmb/default.nix
> @@ -16,14 +16,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-ze8x0vFGnPAIQQicuJxAcBVEeeKOGUHvepRTO4Ejx+g=";
> +    hash = "sha256-siV2cr8YuU4kWRNHGlV29RjeHxCk6mcbK7J15LZguls=";
>    };
>  
>    propagatedBuildInputs = [

I guess we need to add cryptography to propagatedBuildInputs.
https://github.com/skelsec/aiosmb/blob/7d50c87bd62920284f0b712aa3e5b1df9539e752/setup.py#L52
