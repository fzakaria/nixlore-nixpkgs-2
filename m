From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasin-nanpa: init at 2.5.1
Date: Mon, 31 Oct 2022 20:01:44 +0000
Message-ID: <194817.rc1009815417@nixpkgs.nixlore.dev>
In-Reply-To: <194817.patch.c5ec1baa8f23@nixpkgs.nixlore.dev>
References: <194817@nixpkgs.nixlore.dev> <194817.patch.c5ec1baa8f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194817#discussion_r1009815417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nasin-nanpa/default.nix b/pkgs/data/fonts/nasin-nanpa/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +        n=$(stripHash $f)
> +        cp $f $out/share/fonts/opentype/$n
> +    done
> +  '';
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +

```suggestion
```
This is unused
