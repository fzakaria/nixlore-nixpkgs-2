From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quickder: 1.3.0 -> 1.7.1
Date: Mon, 01 Aug 2022 21:14:46 +0000
Message-ID: <184588.rc934925416@nixpkgs.nixlore.dev>
In-Reply-To: <184588.patch.ce9f1f38b1bb@nixpkgs.nixlore.dev>
References: <184588@nixpkgs.nixlore.dev> <184588.patch.ce9f1f38b1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184588#discussion_r934925416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickder/default.nix b/pkgs/development/libraries/quickder/default.nix
> @@ -1,50 +1,58 @@
> [...]
> -      --replace "get_version_from_git" "set (Quick-DER_VERSION 1.2) #"
> -    substituteInPlace ./CMakeLists.txt \
> -      --replace \$\{ARPA2CM_TOOLCHAIN_DIR} "$out/share/ARPA2CM/toolchain/"
> -    patchShebangs python/scripts/
> -  '';
> +  buildInputs =
> +    [
> +      arpa2cm

```suggestion
  buildInputs = [
    arpa2cm
```
and so on
