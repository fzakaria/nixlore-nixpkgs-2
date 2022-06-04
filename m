From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-admonish: init at 1.6.0
Date: Sat, 04 Jun 2022 06:18:02 +0000
Message-ID: <176166.rc889492809@nixpkgs.nixlore.dev>
In-Reply-To: <176166.patch.23be58ef4c77@nixpkgs.nixlore.dev>
References: <176166@nixpkgs.nixlore.dev> <176166.patch.23be58ef4c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176166#discussion_r889492809
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-admonish/default.nix b/pkgs/tools/text/mdbook-admonish/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-v0usxkGWs/qzUPU6ZwtTpUD7hXdSBZGYQifMZnr7sfI=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  meta = with lib; {
> +    description = "A preprocessor for mdbook to add Material Design admonishments.";

```suggestion
    description = "A preprocessor for mdbook to add Material Design admonishments";
```
As per contributing.md descriptions shouldn't end with full-stops
