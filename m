From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-minimap: init at 0.4.3
Date: Fri, 25 Dec 2020 12:45:51 +0000
Message-ID: <107563.rc548868116@nixpkgs.nixlore.dev>
In-Reply-To: <107563.patch.3fb1e542e793@nixpkgs.nixlore.dev>
References: <107563@nixpkgs.nixlore.dev> <107563.patch.3fb1e542e793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107563#discussion_r548868116
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/code-minimap/default.nix b/pkgs/tools/misc/code-minimap/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "03azqy4i15kfpd0gzjaw2di9xva4xdf95yb65b93z3y9y5wy4krc";
> +  };
> +
> +  cargoSha256 = "1rxrdavj07i7qa5rf1i3aj7zdcp7c6lrg8yiy75r6lm4g98izzww";
> +
> +  meta = with stdenv.lib; {
> +    description = "A high performance code minimap render.";

```suggestion
    description = "A high performance code minimap render";
```

see https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes
