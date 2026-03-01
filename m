From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jhide: init at 0.1.0-unstable-2021-05-01
Date: Sun, 01 Mar 2026 18:35:25 +0000
Message-ID: <240771.rc2869631980@nixpkgs.nixlore.dev>
In-Reply-To: <240771.patch.af40a058c4d2@nixpkgs.nixlore.dev>
References: <240771@nixpkgs.nixlore.dev> <240771.patch.af40a058c4d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240771#discussion_r2869631980
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jh/jhide/package.nix b/pkgs/by-name/jh/jhide/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp jhide $out/bin
> +  '';
> +
> +  meta = {
> +    description = "Tool for creating Greasemonkey scripts from AdBlock Plus element filtering lists";
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://gitlab.com/jgkamat/jhide";
```
