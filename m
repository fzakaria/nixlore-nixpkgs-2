From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:40:47 +0000
Message-ID: <142602.rc735380484@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.74dbb75ea436@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.74dbb75ea436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735380484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -41,11 +41,18 @@ stdenv.mkDerivation {
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    python3
> +    bison
> +    flex
> +    gettext
> +    libtool

```suggestion
```
included in autoreconfHook
