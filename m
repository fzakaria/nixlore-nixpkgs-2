From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.radon: init at 6.0.1
Date: Sat, 07 Oct 2023 02:20:43 +0000
Message-ID: <257044.rc1349438357@nixpkgs.nixlore.dev>
In-Reply-To: <257044.patch.812887a713ad@nixpkgs.nixlore.dev>
References: <257044@nixpkgs.nixlore.dev> <257044.patch.812887a713ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257044#discussion_r1349438357
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mando/default.nix b/pkgs/development/python-modules/mando/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "mando";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "rubik";
> +    repo = "mando";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ylrrfo57jqGuWEqCa5RyTT9AagBpUvAfviHkyJPFv08=";

```suggestion
    hash = "sha256-Ylrrfo57jqGuWEqCa5RyTT9AagBpUvAfviHkyJPFv08=";
```
Could you please use `hash` instead?
https://nixos.org/manual/nixpkgs/stable/#fetchurl
