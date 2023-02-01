From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-probability: 0.15.0 -> 0.19.0
Date: Wed, 01 Feb 2023 06:45:37 +0000
Message-ID: <212421.rc1092820274@nixpkgs.nixlore.dev>
In-Reply-To: <212421.patch.642173289539@nixpkgs.nixlore.dev>
References: <212421@nixpkgs.nixlore.dev> <212421.patch.642173289539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212421#discussion_r1092820274
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -35,7 +37,7 @@ let
>        owner = "tensorflow";
>        repo = "probability";
>        rev = "v" + version;
> -      sha256 = "155fgmra90s08vjnp61qxdrpzq74xa3kdzhgdkavwgc25pvxn3mi";
> +      sha256 = "sha256-ZkQ20Qt/RF/leVP6Kc38tGgPz+C6lEuHvoL+s97oksE=";

```suggestion
      hash = "sha256-ZkQ20Qt/RF/leVP6Kc38tGgPz+C6lEuHvoL+s97oksE=";
```
nit
