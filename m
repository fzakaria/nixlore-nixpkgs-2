From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpserver: init at 0.19.0
Date: Sat, 04 Nov 2023 11:43:51 +0000
Message-ID: <258998.rc1382378214@nixpkgs.nixlore.dev>
In-Reply-To: <258998.r1713749709@nixpkgs.nixlore.dev>
References: <258998@nixpkgs.nixlore.dev> <258998.r1713749709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258998#discussion_r1382378214
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpserver/default.nix b/pkgs/development/libraries/libhttpserver/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    ./configure --prefix=$out --enable-same-directory-build
> +    runHook postConfigure
> +  '';
> +
> +  meta = with lib; {
> +    description = "C++ library for creating an embedded Rest HTTP server (and more)";
> +    homepage = "https://github.com/etr/libhttpserver";
> +    license = licenses.lgpl21;

```suggestion
    license = licenses.lgpl21Plus;
```
