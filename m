From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slweb: init at 0.5
Date: Tue, 13 Dec 2022 16:59:23 +0000
Message-ID: <205314.rc1047446857@nixpkgs.nixlore.dev>
In-Reply-To: <205314.patch.a68a3b125512@nixpkgs.nixlore.dev>
References: <205314@nixpkgs.nixlore.dev> <205314.patch.a68a3b125512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205314#discussion_r1047446857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slweb/default.nix b/pkgs/applications/misc/slweb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ redo-apenwarr ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    export PREFIX=$out
> +    redo install

```suggestion
    PREFIX=$out redo install
```
