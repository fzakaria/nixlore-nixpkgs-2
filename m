From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.0.6 -> 2.1.2
Date: Fri, 26 Aug 2022 00:55:19 +0000
Message-ID: <188321.rc955535864@nixpkgs.nixlore.dev>
In-Reply-To: <188321.patch.3ea942905fc2@nixpkgs.nixlore.dev>
References: <188321@nixpkgs.nixlore.dev> <188321.patch.3ea942905fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188321#discussion_r955535864
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -75,13 +75,35 @@ let
> [...]
> -    rev = "533397cdcad5c6401ebd3937d6c1663de2473627"; # tip of branch v2
> -    sha256 = "QnwOgrYxiCa/7t/u6F63Ks8C9E8k6T+hia4JZFhp1LI=";
> +    rev = "03bd00b96ad19e0575939bb7a0b8b08eff22f076"; # tip of branch v2
> +    sha256 = "1rd5yvdr6k03mc3r2y7wxhmiqd69jfvqmpqagxb83y1mn0zfv0pr";
> +  };
> +  vcv-rtaudio = stdenv.mkDerivation rec {
> +    pname = "vcv-rtaudio";
> +    version = "ustable-2020-01-30";

```suggestion
    version = "unstable-2020-01-30";
```
