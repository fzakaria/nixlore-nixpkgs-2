From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 11:58:23 +0000
Message-ID: <254328.rc1320756450@nixpkgs.nixlore.dev>
In-Reply-To: <254328.patch.9f2a0d2f541b@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev> <254328.patch.9f2a0d2f541b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320756450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxifier/package.nix b/pkgs/by-name/tm/tmuxifier/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "tmuxifier";
> +  version = "0.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jimeh";
> +    repo = "tmuxifier";
> +    rev = "v${version}";
> +    sha256 = "sha256-7TvJnvtZEo5h45PcSy3tJN09UblswV0mQbTaKjgLyqw=";

```suggestion
    hash = "sha256-7TvJnvtZEo5h45PcSy3tJN09UblswV0mQbTaKjgLyqw=";
```
