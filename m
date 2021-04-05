From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Mon, 05 Apr 2021 19:45:14 +0000
Message-ID: <89929.rc607290945@nixpkgs.nixlore.dev>
In-Reply-To: <89929@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#discussion_r607290945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/generic.nix b/pkgs/development/libraries/fltk/generic.nix
> @@ -0,0 +1,115 @@
> [...]
> +    ++ optionals stdenv.hostPlatform.isDarwin [ AGL Cocoa GLUT ];
> +
> +  # TODO verify which of these are actually needed?
> +  propagatedBuildInputs = [
> +    stdenv.cc # fltk-config script references build-time compiler
> +    xorgproto
> +  ]
> +  ++ (

```suggestion
  ] ++ (
```
