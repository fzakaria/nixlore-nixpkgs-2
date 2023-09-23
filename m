From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backlight-auto: init at 0.0.1
Date: Sat, 23 Sep 2023 00:21:22 +0000
Message-ID: <256438.rc1334891866@nixpkgs.nixlore.dev>
In-Reply-To: <256438.patch.7cd28027499a@nixpkgs.nixlore.dev>
References: <256438@nixpkgs.nixlore.dev> <256438.patch.7cd28027499a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256438#discussion_r1334891866
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backlight-auto/package.nix b/pkgs/by-name/ba/backlight-auto/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "backlight-auto";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lf94";
> +    repo = "backlight-auto";
> +    rev = "0.0.1";
> +    sha256 = "sha256-QPymwlDrgKM/SXDzJdmfzWLSLU2D7egif1OIUE+SHoI=";

```suggestion
    hash = "sha256-QPymwlDrgKM/SXDzJdmfzWLSLU2D7egif1OIUE+SHoI=";
```
