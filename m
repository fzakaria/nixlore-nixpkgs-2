From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-autopair: init at 1.0
Date: Wed, 10 Feb 2021 15:37:33 +0000
Message-ID: <112661.rc573833419@nixpkgs.nixlore.dev>
In-Reply-To: <112661.patch.d3790990b88c@nixpkgs.nixlore.dev>
References: <112661@nixpkgs.nixlore.dev> <112661.patch.d3790990b88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112661#discussion_r573833419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-autopair/default.nix b/pkgs/shells/zsh/zsh-autopair/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "zsh-autopair";
> +    rev = "v${version}";
> +    sha256 = "1h0vm2dgrmb8i2pvsgis3lshc5b0ad846836m62y8h3rdb3zmpy1";
> +  };
> +
> +  installPhase = ''
> +    install -D autopair.zsh $out/share/zsh/${pname}/autopair.zsh
> +    '';

```suggestion
  '';
```
