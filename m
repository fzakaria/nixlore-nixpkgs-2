From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Sat, 27 Mar 2021 00:06:52 +0000
Message-ID: <117646.rc602638316@nixpkgs.nixlore.dev>
In-Reply-To: <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev> <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646#discussion_r602638316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +# This package is intended to be reworked, it is temporarily using a fork since
> +# the original developer used a non-standard method of specifying .gitmodules.
> +# https://github.com/nullgemm/ly/pull/279
>  
>  stdenv.mkDerivation rec {
> -  pname = "ly";
> -  version = "0.2.1";
> +  name = "ly";

```suggestion
  pname = "ly";
  version = "";
```
version still needs to be set. unstable-XXXX-XX-XX would probably be most fitting here.
