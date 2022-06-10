From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Fri, 10 Jun 2022 14:21:45 +0000
Message-ID: <171577.rc894586707@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r894586707
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  preBuild = ''
> +    mkdir -p driver
> +    cp -r ${playwright-driver}/driver ./
> +  '';
> +
> +  preInstall = ''
> +    # As pip names the wheel "dist", but when installing it will expect a properly formatted filename in dist

```suggestion
    # pip names the wheel "dist", but when installing it will
    # expect a properly formatted filename in dist.
```
