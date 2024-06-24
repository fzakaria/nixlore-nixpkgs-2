From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Mon, 24 Jun 2024 20:30:43 +0000
Message-ID: <247713.rc1651577533@nixpkgs.nixlore.dev>
In-Reply-To: <247713.patch.b47308d815a8@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.patch.b47308d815a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1651577533
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidgi/package.nix b/pkgs/by-name/ti/tidgi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "0.9.6";
> +
> +  src =
> +    if stdenv.isAarch64 then
> +      fetchurl
> +        {
> +          url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}/TidGi-darwin-arm64-${version}.zip";
> +          hash = "sha256-1Z9lxZZWrUVQEhBO/Kt2AS/uNs2XfihdL0iGrguPQ5g";

```suggestion
          hash = "sha256-1Z9lxZZWrUVQEhBO/Kt2AS/uNs2XfihdL0iGrguPQ5g=";
```
