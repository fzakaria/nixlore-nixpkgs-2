From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Fri, 02 Jul 2021 14:01:25 +0000
Message-ID: <128970.rc663036138@nixpkgs.nixlore.dev>
In-Reply-To: <128970.patch.1566968ebfd0@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.patch.1566968ebfd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r663036138
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/durden.nix b/pkgs/desktops/arcan/durden.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p ${placeholder "out"}/share/arcan/appl/
> +    cp -a ./durden ${placeholder "out"}/share/arcan/appl/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://durden.arcan-fe.com/";

use https:

```suggestion
    homepage = "https://durden.arcan-fe.com/";
```
