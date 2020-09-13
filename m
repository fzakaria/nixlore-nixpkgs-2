From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Sun, 13 Sep 2020 07:03:37 +0000
Message-ID: <97868.rc487491494@nixpkgs.nixlore.dev>
In-Reply-To: <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r487491494
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  name = "fac-build";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "droundy";
> +    repo = "fac";
> +    rev = "05c8507e3e4c5484a6f0e1393cea0c37d1d679ae";
> +    sha256 = "sha256:1gifrlb31jy8633rnhny58ccp3wlmd338129c6sh0h1a38vkmsxk";

```suggestion
    sha256 = "1gifrlb31jy8633rnhny58ccp3wlmd338129c6sh0h1a38vkmsxk";
```

More canonical.
