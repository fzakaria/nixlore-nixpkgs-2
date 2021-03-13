From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-new jasper
Date: Sat, 13 Mar 2021 18:28:03 +0000
Message-ID: <116221.rc593784509@nixpkgs.nixlore.dev>
In-Reply-To: <116221.patch.3d15fa8ae656@nixpkgs.nixlore.dev>
References: <116221@nixpkgs.nixlore.dev> <116221.patch.3d15fa8ae656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116221#discussion_r593784509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jasper/default.nix b/pkgs/development/libraries/jasper/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      profile file format, an industry standard for specifying color.
> +
> +      The JasPer software consists of a library and several application
> +      programs. The code is written in the C programming language. This language
> +      was chosen primarily due to the availability of C development environments
> +      for most computing platforms when JasPer was first developed, circa 1999.
> +    '';
> +    license = licenses.mit; # Indeed a custom but similar license

```suggestion
    license = licenses.free; # similar to MIT
```
