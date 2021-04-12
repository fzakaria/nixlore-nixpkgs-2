From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grpc-web: init at 1.2.1
Date: Mon, 12 Apr 2021 13:39:57 +0000
Message-ID: <119220.rc611637924@nixpkgs.nixlore.dev>
In-Reply-To: <119220.patch.e39f90dc94b5@nixpkgs.nixlore.dev>
References: <119220@nixpkgs.nixlore.dev> <119220.patch.e39f90dc94b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119220#discussion_r611637924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-web/default.nix b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  
> +  buildPhase = ''
> +    make plugin
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cd javascript/net/grpc/web && install protoc-gen-grpc-web $out/bin

```suggestion
    cd javascript/net/grpc/web
    install protoc-gen-grpc-web $out/bin
```
