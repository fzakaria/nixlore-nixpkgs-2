From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaa: init at 1.1.1
Date: Sun, 27 Nov 2022 18:40:04 +0000
Message-ID: <203290.rc1032991830@nixpkgs.nixlore.dev>
In-Reply-To: <203290.patch.470353b625e2@nixpkgs.nixlore.dev>
References: <203290@nixpkgs.nixlore.dev> <203290.patch.470353b625e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203290#discussion_r1032991830
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aaa/default.nix b/pkgs/tools/misc/aaa/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-gIOlPjZOcmVLi9oOn4gBv6F+3Eq6t5b/3fKzoFqxclw=";
> +  };
> +  cargoSha256 = "sha256-ugB0r9qiGRurc30GrJH4MKM6fWZ99+f1Gy7/1lSmrwU=";
> +
> +  meta = with lib; {
> +    description = "Terminal viewer for 3a format";
> +    homepage = "https://github.com/DomesticMoth/aaa";
> +    license = with licenses; [ gpl3 ];

```suggestion
    license = with licenses; [ gpl3Only ];
```
