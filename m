From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdrangel: 7.10.0 -> 7.11.0
Date: Sat, 25 Mar 2023 20:47:03 +0000
Message-ID: <223124.rc1148430567@nixpkgs.nixlore.dev>
In-Reply-To: <223124.patch.b5af7c0f8e1c@nixpkgs.nixlore.dev>
References: <223124@nixpkgs.nixlore.dev> <223124.patch.b5af7c0f8e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223124#discussion_r1148430567
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dab_lib/default.nix b/pkgs/development/libraries/dab_lib/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "dab_lib";
> -  version = "unstable-2021-12-28";
> +  version = "unstable-2023-03-25";

```suggestion
  version = "unstable-2023-03-02";
```
The date must be the date of the [last commit](https://github.com/JvanKatwijk/dab-cmdline/commits/master).
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
