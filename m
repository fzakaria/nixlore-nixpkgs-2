From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zix: init at unstable-2022-09-08
Date: Fri, 09 Sep 2022 22:37:45 +0000
Message-ID: <190526.rc967523296@nixpkgs.nixlore.dev>
In-Reply-To: <190526.patch.905471b97e7c@nixpkgs.nixlore.dev>
References: <190526@nixpkgs.nixlore.dev> <190526.patch.905471b97e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190526#discussion_r967523296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sord/default.nix b/pkgs/development/libraries/sord/default.nix
> @@ -1,31 +1,44 @@
> [...]
> +, python3
> +, serd
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "sord";
> -  version = "unstable-2021-01-12";
> +  version = "unstable-2022-09-09";

```suggestion
  version = "0.16.14";
```
