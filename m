From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: add disconnects hotfix
Date: Fri, 26 Mar 2021 14:34:05 +0000
Message-ID: <117680.rc602342588@nixpkgs.nixlore.dev>
In-Reply-To: <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
References: <117680@nixpkgs.nixlore.dev> <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117680#discussion_r602342588
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -44,6 +45,14 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Fixes https://github.com/NixOS/nixpkgs/issues/117663
    (fetchpatch {
```
