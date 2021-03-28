From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sun, 28 Mar 2021 17:58:40 +0000
Message-ID: <117545.rc602910285@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602910285
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ pkg-config glib ];
> +
> +  buildInputs = [ gtk3 ];
> +
> +  cargoSha256 = "1ci139q3dzbgsq0pk2hr351v0h0ql2psvqr92iap63apx3v6kqir";
> +
> +  meta = with lib; {
> +    description = "TeX-Match";

```suggestion
    description = "Search through over 1000 different LaTeX symbols by sketching. A desktop version of detexify";
```
