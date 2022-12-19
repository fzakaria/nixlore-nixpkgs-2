From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: init at 0.1.0
Date: Mon, 19 Dec 2022 01:07:10 +0000
Message-ID: <206786.rc1051705374@nixpkgs.nixlore.dev>
In-Reply-To: <206786.patch.f240364f7318@nixpkgs.nixlore.dev>
References: <206786@nixpkgs.nixlore.dev> <206786.patch.f240364f7318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206786#discussion_r1051705374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-LRzXuZQt5h3exw43UXUwLVIhveYVFw/SQ2YtHI9ZnWc=";
> +  };
> +
> +  buildInputs = [ python3 ];
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  configurePhase = false;
> +  buildPhase = false;

```suggestion
  dontConfigure = true;
  dontBuild = true;
```
but unless they break things just leave them on
