From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Mon, 02 Nov 2020 17:53:57 +0000
Message-ID: <101941.rc516154947@nixpkgs.nixlore.dev>
In-Reply-To: <101941.patch.2907f280d3d9@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.patch.2907f280d3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r516154947
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ]);
> +
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +    ninja
> +    pkg-config
> +    python3Packages.python

Remove

```suggestion
```

We want the host platform interpreter to be picked up.
