From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EasyOCR: init at 1.6.2
Date: Thu, 17 Nov 2022 21:05:18 +0000
Message-ID: <196693.rc1025730336@nixpkgs.nixlore.dev>
In-Reply-To: <196693.r1185090352@nixpkgs.nixlore.dev>
References: <196693@nixpkgs.nixlore.dev> <196693.r1185090352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196693#discussion_r1025730336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/EasyOCR/default.nix b/pkgs/development/python-modules/EasyOCR/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-f+JBSnFMRvVlhRRiL1rJb7a0CNjZPuh6r8r3K1meQCk=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "opencv-python-headless<=4.5.4.60" ""
> +    substituteInPlace requirements.txt \

```suggestion
      --replace "opencv-python-headless<=4.5.4.60" "" \
```
