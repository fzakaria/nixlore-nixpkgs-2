From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tcl-fcgi: init at 0.5.0
Date: Thu, 25 May 2023 19:13:16 +0000
Message-ID: <232208.rc1205914413@nixpkgs.nixlore.dev>
In-Reply-To: <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
References: <232208@nixpkgs.nixlore.dev> <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232208#discussion_r1205914413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    cp -r $src/tcl-src/* $out/lib/tcl-fcgi/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/${src.owner}/${src.repo}";
> +    description = "Tcl interface for the FastCGI protocol";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;

```suggestion
    platforms = tclx.meta.platforms;
```
maybe, not sure
