From: "reardencode" <reardencode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add bitbox02
Date: Fri, 29 May 2020 16:14:57 +0000
Message-ID: <89119.rc432591975@nixpkgs.nixlore.dev>
In-Reply-To: <89119.rc432149855@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev> <89119.rc432149855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119#discussion_r432591975
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6821,6 +6821,10 @@ in {
>  
>    ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
>  
> +  bitbox02 = callPackage ../development/python-modules/bitbox02 { };
> +
> +  noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
> +

done
