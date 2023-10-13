From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 13 Oct 2023 14:49:24 +0000
Message-ID: <260580.rc1358368699@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1358368699
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  dontStrip = true;
> +  dontPatchELF = true;

Is there any reason why you added these? They shouldn't be used without good reason.

```suggestion
```
