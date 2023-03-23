From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 17:12:03 +0000
Message-ID: <222273.rc1146516793@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146516793
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    ''
> +    # Upstream's github actions patch setup.cfg to write base-dir. May be redundant
> +    + ''
> +      echo "" >> python/setup.cfg
> +      echo "[build_ext]" >> python/setup.cfg
> +      echo "base-dir=$PWD" >> python/setup.cfg
> +    ''
> +    # There rest (including buildPhase) is relative to ./python/

```suggestion
    # The rest (including buildPhase) is relative to ./python/
```
