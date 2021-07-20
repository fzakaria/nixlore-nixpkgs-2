From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CopyQ: 3.13.0 -> 4.1.0
Date: Tue, 20 Jul 2021 08:24:05 +0000
Message-ID: <130670.rc672913407@nixpkgs.nixlore.dev>
In-Reply-To: <130670.patch.53b07b7f3395@nixpkgs.nixlore.dev>
References: <130670@nixpkgs.nixlore.dev> <130670.patch.53b07b7f3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130670#discussion_r672913407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
> @@ -1,32 +1,69 @@
> [...]
> +    sha256 = "1iacnd9dn0mrajff80r2g5nlks5sch9lmpl633mnyqmih9dwx2li";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    git

Why do we need git?
