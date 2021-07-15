From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanit-font: init at 2020-06-16
Date: Thu, 15 Jul 2021 17:01:46 +0000
Message-ID: <130213.rc670653662@nixpkgs.nixlore.dev>
In-Reply-To: <130213.patch.d35a78fb7d74@nixpkgs.nixlore.dev>
References: <130213@nixpkgs.nixlore.dev> <130213.patch.d35a78fb7d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130213#discussion_r670653662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanit/default.nix b/pkgs/data/fonts/kanit/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "0p0klb0376r8ki4ap2j99j7jcsq6wgb7m1hf3j1dkncwm7ikmg3h";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/doc/${pname}/css/
> +    mkdir -p $out/share/fonts/{opentype,truetype}

```suggestion
    mkdir -p $out/share/doc/${pname}/css $out/share/fonts/{opentype,truetype}
```
