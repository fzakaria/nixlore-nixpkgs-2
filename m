From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beauties: init at 0.0.14
Date: Mon, 18 Jan 2021 00:24:43 +0000
Message-ID: <97476.rc559263033@nixpkgs.nixlore.dev>
In-Reply-To: <97476.r570112764@nixpkgs.nixlore.dev>
References: <97476@nixpkgs.nixlore.dev> <97476.r570112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97476#discussion_r559263033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/beauties/default.nix b/pkgs/servers/web-apps/beauties/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ go-bindata ];
> +
> +  subPackages = ["cmd/beauties"];
> +
> +  preBuild = ''
> +    	go generate github.com/dsx/beauties/cmd/...

```suggestion
    go generate github.com/dsx/beauties/cmd/...
```
