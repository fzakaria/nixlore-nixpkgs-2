From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 16 Nov 2021 14:44:26 +0000
Message-ID: <108063.rc750344466@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r750344466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ cmark-gfm fastJson xxd libzip.dev ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Minimal Markdown Documentation";
> +    homepage = src.meta.homepage;

```suggestion
    homepage = "https://github.com/ryantm/mmdoc";
```

otherwise I can't click on it.
