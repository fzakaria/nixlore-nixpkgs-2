From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Sun, 13 Sep 2020 06:54:11 +0000
Message-ID: <97868.rc487490677@nixpkgs.nixlore.dev>
In-Reply-To: <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r487490677
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "fac-build";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "droundy";
> +    repo = "fac";
> +    rev = "05c8507e3e4c5484a6f0e1393cea0c37d1d679ae";

Could you ask upstream to tag the release? Then this could be changed into:

```suggestion
    rev = version;
```
