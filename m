From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:14:04 +0000
Message-ID: <200145.rc1017072267@nixpkgs.nixlore.dev>
In-Reply-To: <200145.patch.50c509ecf318@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.patch.50c509ecf318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017072267
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -34,8 +44,14 @@ stdenv.mkDerivation rec {
> [...]
> +    flatbuffers
>    ];
>  
> +  cmakeFlags = [
> +    "-DSURELOG_USE_HOST_FLATBUFFERS=On"
> +  ];
> +
> +

Nit:

```suggestion
```
