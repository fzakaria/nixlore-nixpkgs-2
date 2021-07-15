From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds Rubik font v2.200
Date: Thu, 15 Jul 2021 21:38:46 +0000
Message-ID: <130217.rc670822577@nixpkgs.nixlore.dev>
In-Reply-To: <130217.r707840973@nixpkgs.nixlore.dev>
References: <130217@nixpkgs.nixlore.dev> <130217.r707840973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130217#discussion_r670822577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/rubik/rubik.nix b/pkgs/data/fonts/rubik/rubik.nix
> @@ -0,0 +1,107 @@
> [...]
> +    mkdir -p $out/share/fonts/truetype
> +    cp -a *.ttf $out/share/fonts/truetype/
> +  '';
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = "0hd7969zdwzsyp5dsjlxhpg23byk1i05n2bb42sfr793pvc5g20d";
> +

```suggestion
```
