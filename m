From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Tue, 11 May 2021 09:59:07 +0000
Message-ID: <122561.rc630026214@nixpkgs.nixlore.dev>
In-Reply-To: <122561.patch.f3379482072d@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev> <122561.patch.f3379482072d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#discussion_r630026214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bisect-rustc/default.nix b/pkgs/development/tools/rust/cargo-bisect-rustc/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-LEmILWVU6hbh2FmdnQVV1Ob2MQvj+/lCr1hdRoTIOkI=";
> +  };
> +
> +  patches =
> +    let
> +      patchelfPatch = runCommand "0001-dynamically-patchelf-binaries.patch"
> +        {

```suggestion
      patchelfPatch = runCommand "0001-dynamically-patchelf-binaries.patch" {
```

please re-intent the below.
