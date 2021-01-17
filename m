From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Sun, 17 Jan 2021 10:01:06 +0000
Message-ID: <107845.rc559125913@nixpkgs.nixlore.dev>
In-Reply-To: <107845.r570041192@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.r570041192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r559125913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel2/default.nix b/pkgs/development/libraries/openbabel2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    })
> +  ];
> +
> +  buildInputs = [ zlib libxml2 eigen python cairo pcre ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
