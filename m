From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nat: init at 2.1.14
Date: Thu, 08 Jul 2021 07:28:29 +0000
Message-ID: <129535.rc665939540@nixpkgs.nixlore.dev>
In-Reply-To: <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev> <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535#discussion_r665939540
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nat/default.nix b/pkgs/tools/misc/nat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:0629nfcf43pzkx1rp6k1nr5sdpsjsgrs21f8yc7g20kxlnppc7z3";
> +  };
> +
> +  cargoSha256 = "sha256:1kzsh8c1q51bfvpq13a1i74ss9yms4zjw8gxx2fggj69xhpy3pkg";
> +
> +  meta = with lib; {
> +    description = "`ls` alternative with useful info and a splash of color art";

Maybe something like

```suggestion
    description = "Tool to list files or directories with color support";
```
