From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Tue, 07 Nov 2023 03:08:59 +0000
Message-ID: <260902.rc1384308566@nixpkgs.nixlore.dev>
In-Reply-To: <260902.r1716698707@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.r1716698707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1384308566
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postInstall = ''
> +    make sysconfigdir=$out/etc/conf.d install
> +  '';
> +
> +  meta = with lib; {
> +    description = "Makes applications run faster by prefetching binaries and shared objects";
> +    homepage = "http://sourceforge.net/projects/preload";

```suggestion
    homepage = "https://sourceforge.net/projects/preload";
```
