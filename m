From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-epsilon: 15.3.2 -> 15.5.0
Date: Wed, 12 May 2021 21:03:10 +0000
Message-ID: <122760.rc631400134@nixpkgs.nixlore.dev>
In-Reply-To: <122760.patch.8f492d3e05bb@nixpkgs.nixlore.dev>
References: <122760@nixpkgs.nixlore.dev> <122760.patch.8f492d3e05bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122760#discussion_r631400134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
> @@ -44,10 +52,14 @@ stdenv.mkDerivation rec {
> [...]
>      license = licenses.cc-by-nc-sa-40;
>      maintainers = with maintainers; [ erikbackman ];
>      platforms = [ "x86_64-linux" ];
>    };
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +  };

```suggestion
```
