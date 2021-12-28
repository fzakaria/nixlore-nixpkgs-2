From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sagetex: init at 3.6
Date: Tue, 28 Dec 2021 13:04:37 +0000
Message-ID: <151876.rc775898620@nixpkgs.nixlore.dev>
In-Reply-To: <151876.patch.35fa5b5ee620@nixpkgs.nixlore.dev>
References: <151876@nixpkgs.nixlore.dev> <151876.patch.35fa5b5ee620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151876#discussion_r775898620
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    path="$out/tex/latex/sagetex"
> +    mkdir -p "$path"
> +    cp -va *.sty *.cfg *.def "$path/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "embed code, results of computations, and plots from Sage into LaTeX documents";

```suggestion
    description = "Embed code, results of computations, and plots from Sage into LaTeX documents";
```
