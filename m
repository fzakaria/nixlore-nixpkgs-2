From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.transmission-rpc: 0.11 -> 3.2.2
Date: Sun, 07 Feb 2021 00:06:47 +0000
Message-ID: <112237.rc571506551@nixpkgs.nixlore.dev>
In-Reply-To: <112237.patch.5c2a8eec4ac6@nixpkgs.nixlore.dev>
References: <112237@nixpkgs.nixlore.dev> <112237.patch.5c2a8eec4ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112237#discussion_r571506551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7851,7 +7851,9 @@ in {
>  
>    translationstring = callPackage ../development/python-modules/translationstring { };
>  
> -  transmissionrpc = callPackage ../development/python-modules/transmissionrpc { };
> +  transmission-rpc = callPackage ../development/python-modules/transmission-rpc { };
> +
> +  transmissionrpc = self.transmission-rpc; # alias for compatibility 2020-02-07

```suggestion
  transmission-rpc = callPackage ../development/python-modules/transmission-rpc { };
  transmissionrpc = self.transmission-rpc; # alias for compatibility 2020-02-07
```
