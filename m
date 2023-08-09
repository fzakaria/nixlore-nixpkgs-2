From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: init at 1.9.4
Date: Wed, 09 Aug 2023 13:45:03 +0000
Message-ID: <247991.rc1288508681@nixpkgs.nixlore.dev>
In-Reply-To: <247991@nixpkgs.nixlore.dev>
References: <247991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247991#discussion_r1288508681
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boilr/default.nix b/pkgs/games/boilr/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "BoilR";
> +  version = "1.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "PhilipK";
> +    repo = "BoilR";
> +    rev = "v.${version}";
> +    sha256 = "sha256-mdkRuEzfWhdbX0DD6uwc1o8kXjqk1Y0+FFKHrM2m81w=";

```suggestion
    hash = "sha256-mdkRuEzfWhdbX0DD6uwc1o8kXjqk1Y0+FFKHrM2m81w=";
```
