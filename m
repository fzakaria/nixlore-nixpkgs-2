From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 12:09:26 +0000
Message-ID: <221229.rc1141008034@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1140389718@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1140389718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1141008034
X-GitHub-Login: euank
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

Done
