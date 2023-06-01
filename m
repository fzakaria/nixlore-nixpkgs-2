From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tcl-fcgi: init at 0.5.0
Date: Thu, 01 Jun 2023 11:37:01 +0000
Message-ID: <232208.rc1213018311@nixpkgs.nixlore.dev>
In-Reply-To: <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
References: <232208@nixpkgs.nixlore.dev> <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232208#discussion_r1213018311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  unpackPhase = ''
> +    mkdir -p $out/lib/tcl-fcgi
> +    cp -r $src/tcl-src/* $out/lib/tcl-fcgi/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/${src.owner}/${src.repo}";

```suggestion
    homepage = "https://github.com/mpcjanssen/tcl-fcgi";
```
I can't copy the substituted variant
