From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plr: init at 8.4.1
Date: Mon, 01 Feb 2021 18:57:47 +0000
Message-ID: <91155.rc568064797@nixpkgs.nixlore.dev>
In-Reply-To: <91155.patch.87f04c6e5412@nixpkgs.nixlore.dev>
References: <91155@nixpkgs.nixlore.dev> <91155.patch.87f04c6e5412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91155#discussion_r568064797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/plr.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ R postgresql ];
> +  preBuild = ''
> +    export USE_PGXS=1
> +  '';
> +  installPhase = ''
> +    echo $out

```suggestion
  '';

  installPhase = ''
```
