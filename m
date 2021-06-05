From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Sat, 05 Jun 2021 19:28:29 +0000
Message-ID: <124779.rc646027037@nixpkgs.nixlore.dev>
In-Reply-To: <124779.patch.59e541936721@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev> <124779.patch.59e541936721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#discussion_r646027037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -44,6 +44,8 @@ let
>      name = "${name}-${version}";
>      inherit version;
>  
> +    nativeBuildInputs = [ gnused ];
> +

```suggestion
```

part of the stdenv.
