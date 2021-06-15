From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.12.2 -> 2.13.1
Date: Tue, 15 Jun 2021 19:58:42 +0000
Message-ID: <126979.rc652109017@nixpkgs.nixlore.dev>
In-Reply-To: <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
References: <126979@nixpkgs.nixlore.dev> <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126979#discussion_r652109017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -40,11 +43,10 @@ stdenv.mkDerivation {
> [...]
> -  nativeBuildInputs = [
> -    unzip
> -  ];
> +  nativeBuildInputs = [ unzip ];
>  
> -  src = sources."${version}-${stdenv.hostPlatform.system}" or (throw "unsupported version/system: ${version}/${stdenv.hostPlatform.system}");
> +  src = sources."${version}-${stdenv.hostPlatform.system}" or (throw
> +    "unsupported version/system: ${version}/${stdenv.hostPlatform.system}");

```suggestion
  src = sources."${version}-${stdenv.hostPlatform.system}" or (throw "unsupported version/system: ${version}/${stdenv.hostPlatform.system}");
```
