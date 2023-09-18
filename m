From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.intake: unstable-2023-08-24 -> 0.7.0
Date: Mon, 18 Sep 2023 15:57:14 +0000
Message-ID: <255872.rc1328947958@nixpkgs.nixlore.dev>
In-Reply-To: <255872.patch.54d991232fac@nixpkgs.nixlore.dev>
References: <255872@nixpkgs.nixlore.dev> <255872.patch.54d991232fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255872#discussion_r1328947958
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
> @@ -26,16 +25,16 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "81b1567a2030adfb22b856b4f63cefe35de68983";
> -    hash = "sha256-S2PoUN0Bao5VULfHhgbXXowopPLm/njAHO3dIM8ILno=";
> +    owner = "intake";
> +    repo = "intake";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
