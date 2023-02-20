From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:15:17 +0000
Message-ID: <217229.rc1112140283@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112140283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    in
> +    ''
> +      dep_path=$sourceRoot/zig-cache/zigmod/deps/git/${dir_path}/${rev}
> +      mkdir -p $dep_path
> +      cp -r ${store_path}/* $dep_path
> +    '';
> +
> +  copyDeps = lib.concatMapStrings copyDep deps;

```suggestion
```
