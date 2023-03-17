From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 15:35:08 +0000
Message-ID: <221229.rc1140389718@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140389718
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,265 @@
> [...]
> -  propagatedBuildInputs = [
> -    pyqtwebengine
> -    sqlalchemy
> +  patches = [
> +    ./gl-fixup.patch
> +    ./no-update-check.patch
> +    ./0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
> +    ./0002-Allow-setting-YARN_BINARY-for-the-build-system.patch

```suggestion
    # https://github.com/ankitects/anki/pull/2446
    ./0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
    ./0002-Allow-setting-YARN_BINARY-for-the-build-system.patch
```
