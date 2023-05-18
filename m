From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: init at 1.0.0
Date: Thu, 18 May 2023 16:42:27 +0000
Message-ID: <231784.rc1198044690@nixpkgs.nixlore.dev>
In-Reply-To: <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
References: <231784@nixpkgs.nixlore.dev> <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231784#discussion_r1198044690
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t $out/share/fonts/truetype/ ttf/*.ttf
> +    install -Dm644 -t $out/share/fonts/opentype/ otf/*.otf
> +    runHook postInstall
> +  '';
> +
> +

```suggestion

```
