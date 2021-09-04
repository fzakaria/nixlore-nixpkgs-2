From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sat, 04 Sep 2021 00:24:53 +0000
Message-ID: <136103.rc702207519@nixpkgs.nixlore.dev>
In-Reply-To: <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r702207519
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.build2.org/";
> +    description = ''
> +      An open source, cross-platform build
> +      toolchain that aims to approximate Rust Cargo's convenience
> +    '';

```suggestion
    description = "build2 build system";
```
Might be a little too long for a one-liner. I like to use the package subtitle from cppget (https://cppget.org/build2).
