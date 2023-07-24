From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 24 Jul 2023 15:53:21 +0000
Message-ID: <244656.rc1272454254@nixpkgs.nixlore.dev>
In-Reply-To: <244656.patch.c0980c450417@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.patch.c0980c450417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1272454254
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/justext/default.nix b/pkgs/development/python-modules/justext/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    coverage
> +  ];
> +
> +  pythonImportsCheck = [ "justext" ];
> +
> +  meta = with lib; {
> +    description = "Heuristic based boilerplate removal tool";
> +    homepage = "https://github.com/miso-belica/jusText";

```suggestion
    homepage = "https://github.com/miso-belica/jusText";
    changelog = "https://github.com/miso-belica/jusText/blob/v${version}/CHANGELOG.rst":
```
