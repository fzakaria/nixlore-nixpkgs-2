From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.9.2 -> 1.10.2
Date: Mon, 19 Dec 2022 12:49:53 +0000
Message-ID: <206835.rc1052165662@nixpkgs.nixlore.dev>
In-Reply-To: <206835.patch.79bd738255a6@nixpkgs.nixlore.dev>
References: <206835@nixpkgs.nixlore.dev> <206835.patch.79bd738255a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206835#discussion_r1052165662
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -246,8 +227,18 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
>      # Disable unneeded code coverage test
>      substituteInPlace src/setup.cfg \
>        --replace "--cov --cov-report=html" ""
> +    # Fix test with typo

```suggestion
    # OCR on nixos recognizes the space in the picture, upstreams CI doesn't. See https://github.com/paperless-ngx/paperless-ngx/pull/2216
```
