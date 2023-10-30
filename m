From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 13:47:07 +0000
Message-ID: <260902.rc1376252202@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376252202
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postInstall = ''
> +    make sysconfigdir=$out/etc/conf.d install
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Makes applications run faster by prefetching binaries and shared objects";

nit:
```suggestion
    description = "Makes applications run faster by prefetching binaries and shared objects";
```
