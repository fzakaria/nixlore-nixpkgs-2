From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Thu, 03 Mar 2022 13:14:43 +0000
Message-ID: <157087.rc818643286@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.5c029ba214cd@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.5c029ba214cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r818643286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alglib/default.nix b/pkgs/development/libraries/alglib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  patches = [
> +    ./patch-alglib-CMakeLists.patch
> +  ];
> +
> +  meta = with lib; {
> +    description = "Numerical analysis and data processing library";
> +    homepage = "http://www.alglib.net/";

```suggestion
    homepage = "https://www.alglib.net/";
```
