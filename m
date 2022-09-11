From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] konf: init at 0.2.0
Date: Sun, 11 Sep 2022 10:56:54 +0000
Message-ID: <190760.rc967805662@nixpkgs.nixlore.dev>
In-Reply-To: <190760.patch.58fe78b99b16@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev> <190760.patch.58fe78b99b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760#discussion_r967805662
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev    = "main";
> +    owner  = "SimonTheLeg";
> +    repo   = "konf-go";
> +    sha256 = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
> +  };
> +
> +  vendorSha256 = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";

This naming is preferred because [soon](https://github.com/NixOS/rfcs/pull/131) it will be the default.
```suggestion
  vendorHash = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
```
