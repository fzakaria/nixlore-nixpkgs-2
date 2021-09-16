From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chonburi-font: init at unstable-2021-09-15
Date: Thu, 16 Sep 2021 18:25:32 +0000
Message-ID: <138131.rc710370500@nixpkgs.nixlore.dev>
In-Reply-To: <138131.patch.59740c03de7f@nixpkgs.nixlore.dev>
References: <138131@nixpkgs.nixlore.dev> <138131.patch.59740c03de7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138131#discussion_r710370500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/chonburi/default.nix b/pkgs/data/fonts/chonburi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "daf26bf77d82fba50eaa3aa3fad905cb9f6b5e28";
> +    sha256 = "sha256-oC7ZCfNOyvGtqT9+Ap/CfCHzdWNzeCuac2dJ9fctgB8=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/doc/${pname} $out/share/fonts/{opentype,truetype}
> +
> +    cp $src/OFL.txt $src/BRIEF.md $out/share/doc/${pname}

```suggestion
    mkdir -p $out/share/doc/chonburi $out/share/fonts/{opentype,truetype}

    cp $src/OFL.txt $src/BRIEF.md $out/share/doc/chonburi
```
