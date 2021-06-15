From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:22:44 +0000
Message-ID: <126894.rc651379960@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651379960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opus-tools/default.nix b/pkgs/applications/audio/opus-tools/default.nix
> @@ -1,9 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "opus-tools-0.2";
> +  pname = "opus-tools";
> +  version = "0.2";
> +
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/opus/${name}.tar.gz";
> +    url = "http://downloads.xiph.org/releases/opus/${pname}-${version}.tar.gz";

```suggestion
    url = "https://downloads.xiph.org/releases/opus/${pname}-${version}.tar.gz";
```
