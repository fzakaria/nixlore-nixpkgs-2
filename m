From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 12 Oct 2023 09:32:19 +0000
Message-ID: <257473.rc1356555668@nixpkgs.nixlore.dev>
In-Reply-To: <257473.patch.7db47744f53d@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.patch.7db47744f53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1356555668
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -13,6 +13,7 @@
>  , nativeImageBuildArgs ? [
>      (lib.optionalString stdenv.isDarwin "-H:-CheckToolchain")
>      "-H:Name=${executable}"
> +    "-march=compatiblity"

```suggestion
    "-march=compatibility"
```
