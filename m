From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 07 Sep 2022 06:54:13 +0000
Message-ID: <184511.rc964450858@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338466@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r964450858
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    # https://github.com/microsoft/playwright-python/blob/b5273b84d749a5064cc6e0329c900e1fdcb0e744/setup.py#L144-L162
> +    rm -r driver
> +    ln -s ${driver} driver
> +
> +    popd
> +  '';
> +
> +  # Skip tests because they require network access.

Gonna defer to the past discussion on @techknowlogick's original PR here: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r874248484
