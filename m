From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kics: init at 1.5.12
Date: Tue, 26 Jul 2022 02:59:12 +0000
Message-ID: <182841.rc929480777@nixpkgs.nixlore.dev>
In-Reply-To: <182841.rc929116393@nixpkgs.nixlore.dev>
References: <182841@nixpkgs.nixlore.dev> <182841.rc929116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182841#discussion_r929480777
X-GitHub-Login: patryk4815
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

done
