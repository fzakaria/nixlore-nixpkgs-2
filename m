From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossa: init at 0.2.2
Date: Thu, 23 Feb 2023 16:09:04 +0000
Message-ID: <217698.rc1115921416@nixpkgs.nixlore.dev>
In-Reply-To: <217698.patch.1746d534ee56@nixpkgs.nixlore.dev>
References: <217698@nixpkgs.nixlore.dev> <217698.patch.1746d534ee56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217698#discussion_r1115921416
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gossa/default.nix b/pkgs/applications/networking/gossa/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-eMO9aoI+otGQcvBUJtxciQ7yhUidYizLrDjMVchH3qA=";
> +    fetchSubmodules = true;
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pldubouilh/gossa";
> +    description = "A fast and simple multimedia fileserver ";

```suggestion
    description = "A fast and simple multimedia fileserver";
```
