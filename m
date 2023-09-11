From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headphones-toolbox: init at 0.0.3
Date: Mon, 11 Sep 2023 19:22:55 +0000
Message-ID: <254611.rc1321980317@nixpkgs.nixlore.dev>
In-Reply-To: <254611.patch.abe6f8430289@nixpkgs.nixlore.dev>
References: <254611@nixpkgs.nixlore.dev> <254611.patch.abe6f8430289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254611#discussion_r1321980317
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [
> +    webkitgtk
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin

```suggestion
    runHook preInstall

    mkdir -p $out/bin
```
