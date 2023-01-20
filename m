From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Fri, 20 Jan 2023 17:25:15 +0000
Message-ID: <210256.rc1082863249@nixpkgs.nixlore.dev>
In-Reply-To: <210256.patch.5873421888a2@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev> <210256.patch.5873421888a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#discussion_r1082863249
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/locate-dominating-file/default.nix b/pkgs/tools/misc/locate-dominating-file/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp src/locate-dominating-file.sh $out/bin/locate-dominating-file
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  doCheck = true;
```

Now that the expression is working, let's try ofBorg again and wait its dreadful log...
