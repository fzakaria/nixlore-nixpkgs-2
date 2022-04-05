From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brmodelo: init at 3.31
Date: Tue, 05 Apr 2022 13:02:18 +0000
Message-ID: <161706.rc842758595@nixpkgs.nixlore.dev>
In-Reply-To: <161706.patch.77cb84ef5504@nixpkgs.nixlore.dev>
References: <161706@nixpkgs.nixlore.dev> <161706.patch.77cb84ef5504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161706#discussion_r842758595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/brmodelo/default.nix b/pkgs/applications/science/engineering/brmodelo/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      name = "fix-param-errors.patch";
> +      url =
> +        "https://github.com/yuuyins/brModelo/commit/8a508aaba0bcffe13a3f95cff495230beea36bc4.patch";
> +      sha256 = "sha256-qME9gZChSMzu1vs9HaosD+snb+jlOrQLY97meNoA8oU=";
> +    })
> +  ];
> +
> +  buildPhase = "ant";

```suggestion
  buildPhase = ''
    ant
  '';
```
