From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Sat, 02 Jul 2022 06:14:54 +0000
Message-ID: <179732.rc912326448@nixpkgs.nixlore.dev>
In-Reply-To: <179732.patch.bcd503e7fc94@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.patch.bcd503e7fc94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r912326448
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    TTF_DIR=$out/share/fonts/truetype
> +    DOC_DIR=$out/share/doc
> +
> +    mkdir -p $TTF_DIR $DOC_DIR
> +

```suggestion
  # Adjust the nonstandard naming conventions
```
