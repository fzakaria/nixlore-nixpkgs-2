From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3bar-river: init at 0.1.3
Date: Thu, 21 Sep 2023 22:52:08 +0000
Message-ID: <256425.rc1333672656@nixpkgs.nixlore.dev>
In-Reply-To: <256425.patch.f84c8cce4d13@nixpkgs.nixlore.dev>
References: <256425@nixpkgs.nixlore.dev> <256425.patch.f84c8cce4d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256425#discussion_r1333672656
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3bar-river/package.nix b/pkgs/by-name/i3/i3bar-river/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "i3bar-river";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "MaxVerevkin";
> +    repo = pname;

```suggestion
    repo = "i3bar-river";
```
