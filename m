From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Sun, 08 May 2022 22:09:02 +0000
Message-ID: <172016.rc867547690@nixpkgs.nixlore.dev>
In-Reply-To: <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev> <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#discussion_r867547690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/nginx-doc/default.nix b/pkgs/data/documentation/nginx-doc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/doc/nginx
> +    mv libxslt/en $out/share/doc/nginx
> +  '';
> +
> +  meta = with lib; {
> +    description = "A reverse proxy and lightweight webserver (documentation)";
> +    homepage    = "http://nginx.org";

```suggestion
    homepage    = "https://nginx.org/";
```
