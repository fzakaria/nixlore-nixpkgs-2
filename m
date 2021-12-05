From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Sun, 05 Dec 2021 11:38:52 +0000
Message-ID: <148593.rc762549204@nixpkgs.nixlore.dev>
In-Reply-To: <148593.patch.92c24a12a778@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.patch.92c24a12a778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r762549204
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
> @@ -140,6 +141,8 @@ stdenv.mkDerivation rec {
>  
>    buildFlags = [
>      "sdk_install_pkg"
> +  ] ++ optional debug [

```suggestion
  ] ++ optionals debug [
```
