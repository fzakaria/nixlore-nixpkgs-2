From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: init at 0.5.1
Date: Sun, 16 May 2021 23:49:25 +0000
Message-ID: <123037.rc633156943@nixpkgs.nixlore.dev>
In-Reply-To: <123037.patch.536b5f81655e@nixpkgs.nixlore.dev>
References: <123037@nixpkgs.nixlore.dev> <123037.patch.536b5f81655e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123037#discussion_r633156943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/reproxy/default.nix b/pkgs/servers/reproxy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 $GOPATH/bin/app $out/bin/reproxy
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple edge server / reverse proxy";
> +    homepage = "http://reproxy.io/";

```suggestion
    homepage = "https://reproxy.io/";
```
