From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devour: init at 12
Date: Mon, 09 Nov 2020 20:55:50 +0000
Message-ID: <103227.rc520114454@nixpkgs.nixlore.dev>
In-Reply-To: <103227.patch.8e995109f28c@nixpkgs.nixlore.dev>
References: <103227@nixpkgs.nixlore.dev> <103227.patch.8e995109f28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103227#discussion_r520114454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/devour/default.nix b/pkgs/tools/X11/devour/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "12";
> +  name = "devour-${version}";
> +  src = fetchFromGitHub {
> +    owner = "salman-abedin";
> +    repo = "devour";
> +    rev = version;
> +    sha256 = "1qq5l6d0fn8azg7sj7a4m2jsmhlpswl5793clcxs1p34vy4wb2lp";
> +  };

```suggestion
  pname = "devour";
  version = "12";


  src = fetchFromGitHub {
    owner = "salman-abedin";
    repo = "devour";
    rev = version;
    sha256 = "1qq5l6d0fn8azg7sj7a4m2jsmhlpswl5793clcxs1p34vy4wb2lp";
  };
```
