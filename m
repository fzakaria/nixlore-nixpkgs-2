From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 24 Jul 2023 15:52:18 +0000
Message-ID: <244656.rc1272453083@nixpkgs.nixlore.dev>
In-Reply-To: <244656.patch.5731572c47b9@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.patch.5731572c47b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1272453083
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/courlan/default.nix b/pkgs/development/python-modules/courlan/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pytest
> +  ];
> +
> +  pythonImportsCheck = [ "courlan" ];
> +
> +  meta = with lib; {
> +    description = "Clean, filter and sample URLs to optimize data collection";
> +    homepage = "https://github.com/adbar/courlan";

```suggestion
    homepage = "https://github.com/adbar/courlan";
    changelog = "https://github.com/adbar/courlan/blob/v${version}/HISTORY.md";
```
