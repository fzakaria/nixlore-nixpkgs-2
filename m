From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 01:03:28 +0000
Message-ID: <101796.rc512355739@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.3c5f402e6e63@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.3c5f402e6e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r512355739
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/tilp2/default.nix b/pkgs/applications/science/math/tilp2/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    libticalcs2
> +    libticonv
> +    libtifiles2
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    changelog = "http://lpg.ticalc.org/prj_tilp/news.html";
> +    description = "TiLP can transfer data between Texas Instruments graphing calculators and a computer.";

Suggest change to
```nix
description = "Transfer data between Texas Instruments graphing calculators and a computer";
```
