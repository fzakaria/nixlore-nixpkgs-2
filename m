From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-python-api: init at 0.0.3
Date: Thu, 10 Aug 2023 15:11:07 +0000
Message-ID: <244551.rc1290286722@nixpkgs.nixlore.dev>
In-Reply-To: <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
References: <244551@nixpkgs.nixlore.dev> <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244551#discussion_r1290286722
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "33d29fd11b6849e0c5000800ba4b3e124f9683938cf2a99ddde0e86808006b70";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  nativeBuildInputs = [ setuptools ];

  propagatedBuildInputs = [
    requests
  ];
```
