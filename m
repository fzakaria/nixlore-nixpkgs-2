From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.40 -> 0.41, add darwin support
Date: Fri, 29 Jul 2022 16:31:04 +0000
Message-ID: <183716.rc933439937@nixpkgs.nixlore.dev>
In-Reply-To: <183716.patch.4acf603df206@nixpkgs.nixlore.dev>
References: <183716@nixpkgs.nixlore.dev> <183716.patch.4acf603df206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183716#discussion_r933439937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phodav/default.nix b/pkgs/tools/networking/phodav/default.nix
> @@ -12,13 +12,26 @@ in stdenv.mkDerivation rec {
>      sha256 = "045rdzf8isqmzix12lkz6z073b5qvcqq6ad028advm5gf36skw3i";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

```suggestion
  patches = [
```
