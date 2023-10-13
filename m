From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2023.03.25
Date: Fri, 13 Oct 2023 16:07:34 +0000
Message-ID: <256045.rc1358463959@nixpkgs.nixlore.dev>
In-Reply-To: <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
References: <256045@nixpkgs.nixlore.dev> <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256045#discussion_r1358463959
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/olivetin/default.nix b/pkgs/tools/admin/olivetin/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp OliveTin $out/bin/
> +  '';
> +  meta = {
> +    description = "OliveTin gives safe and simple access to predefined shell commands from a web interface.";

```suggestion
    description = "OliveTin gives safe and simple access to predefined shell commands from a web interface";
```

> Don’t include a period at the end.
