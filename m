From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kics: init at 1.5.12
Date: Mon, 25 Jul 2022 17:12:09 +0000
Message-ID: <182841.rc929116393@nixpkgs.nixlore.dev>
In-Reply-To: <182841.patch.aa4613dc6c06@nixpkgs.nixlore.dev>
References: <182841@nixpkgs.nixlore.dev> <182841.patch.aa4613dc6c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182841#discussion_r929116393
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/kics/default.nix b/pkgs/tools/admin/kics/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-X github.com/Checkmarx/kics/internal/constants.Version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = ''
> +        Find security vulnerabilities, compliance issues, and infrastructure misconfigurations early in the development
> +        cycle of your infrastructure-as-code with KICS by Checkmarx.
> +    '';

```suggestion
    description = ''
      Find security vulnerabilities, compliance issues, and infrastructure misconfigurations early in the development
      cycle of your infrastructure-as-code with KICS by Checkmarx.
    '';
```
