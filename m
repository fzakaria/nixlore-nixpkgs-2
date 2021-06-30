From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weidu: init at 247
Date: Wed, 30 Jun 2021 22:27:07 +0000
Message-ID: <128722.rc661850788@nixpkgs.nixlore.dev>
In-Reply-To: <128722.patch.9bf8cea055a7@nixpkgs.nixlore.dev>
References: <128722@nixpkgs.nixlore.dev> <128722.patch.9bf8cea055a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128722#discussion_r661850788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/weidu/default.nix b/pkgs/tools/games/weidu/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace elkhound ${elkhound}/bin/elkhound
> +
> +    mkdir -p obj/{.depend,x86_LINUX}
> +  '';
> +
> +  nativeBuildInputs = [ elkhound ocaml' perl which ];
> +
> +  buildFlags = "weidu weinstall tolower";

```suggestion
  buildFlags = [ "weidu" "weinstall" "tolower" ];
```
