From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conv{bin,img,font}: init at {3.0,8.3,1.0}
Date: Thu, 29 Oct 2020 12:36:59 +0000
Message-ID: <102017.rc514224619@nixpkgs.nixlore.dev>
In-Reply-To: <102017.patch.448729ea16c1@nixpkgs.nixlore.dev>
References: <102017@nixpkgs.nixlore.dev> <102017.patch.448729ea16c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102017#discussion_r514224619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/convfont/default.nix b/pkgs/tools/misc/convfont/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "drdnar";
> +    repo = pname;
> +    rev = "v20190438";
> +    sha256 = "1lj24yq5gj9hxhy1srk73521q95zyqzkws0q4v271hf5wmqaxa2f";
> +  };
> +
> +  installPhase = ''
> +    install -D convfont $out/bin/convfont

```suggestion
    install -Dm755 convfont $out/bin/convfont
```
