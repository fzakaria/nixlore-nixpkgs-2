From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paging-calculator: init at 0.1.2
Date: Sat, 18 Feb 2023 02:51:25 +0000
Message-ID: <216865.rc1110529455@nixpkgs.nixlore.dev>
In-Reply-To: <216865.patch.4d6552b48e75@nixpkgs.nixlore.dev>
References: <216865@nixpkgs.nixlore.dev> <216865.patch.4d6552b48e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216865#discussion_r1110529455
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/paging-calculator/default.nix b/pkgs/development/tools/paging-calculator/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +      It takes a (virtual) address in hexadecimal format and shows you which index will be used for
> +      what page-table level. It can be installed with $ cargo install paging-calculator.
> +    '';
> +    homepage = "https://github.com/phip1611/paging-calculator";
> +    changelog = "https://github.com/phip1611/paging-calculator/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ phip1611 ];

```suggestion
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ phip1611 ];
```
