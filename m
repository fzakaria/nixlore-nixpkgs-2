From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: support proxy
Date: Thu, 07 Oct 2021 21:27:30 +0000
Message-ID: <140746.rc724546095@nixpkgs.nixlore.dev>
In-Reply-To: <140746.patch.57a1b8476b0d@nixpkgs.nixlore.dev>
References: <140746@nixpkgs.nixlore.dev> <140746.patch.57a1b8476b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140746#discussion_r724546095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -15,28 +35,44 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      cmake
>        pkg-config
>      ];
>  
>    buildInputs =
> -    [ asio
> +    [

```suggestion
```
