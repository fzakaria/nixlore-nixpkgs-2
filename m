From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Thu, 22 Jul 2021 00:56:37 +0000
Message-ID: <130847.rc674436488@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r674436488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qmk-udev-rules/default.nix b/pkgs/os-specific/linux/qmk-udev-rules/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "08d2ri9g6lky3ixd5h0scm95hgc52lcjr3vcnmpdxn780q9ygmkm";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    runHook postBuild
> +  '';
> +

```suggestion
  dontBuild = true;
```
