From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: add disconnects hotfix
Date: Fri, 26 Mar 2021 12:27:03 +0000
Message-ID: <117680.rc602241285@nixpkgs.nixlore.dev>
In-Reply-To: <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
References: <117680@nixpkgs.nixlore.dev> <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117680#discussion_r602241285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -44,6 +44,11 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
>  
> +  patches = [
> +    # disconnect fix -> https://github.com/bluez/bluez/commit/28ddec8d6
> +    ./28ddec8d6.patch

Can we fetch https://github.com/bluez/bluez/commit/28ddec8d6b829e002fa268c07b71e4c564ba9e16.patch instead?
