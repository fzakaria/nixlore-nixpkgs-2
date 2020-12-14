From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.27.0 -> 0.36.10
Date: Mon, 14 Dec 2020 23:20:59 +0000
Message-ID: <106779.rc542918198@nixpkgs.nixlore.dev>
In-Reply-To: <106779.patch.8cea3c486672@nixpkgs.nixlore.dev>
References: <106779@nixpkgs.nixlore.dev> <106779.patch.8cea3c486672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106779#discussion_r542918198
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/tfsec/default.nix b/pkgs/development/tools/analysis/tfsec/default.nix
> @@ -2,23 +2,23 @@
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://github.com/liamg/tfsec";
> +    homepage = "https://github.com/tfsec/tfsec";
>      description = "Static analysis powered security scanner for your terraform code";
>      license = licenses.mit;
> -    maintainers = [ maintainers.marsam ];
> +    maintainers = [ maintainers.anhdle14 ];

```suggestion
    maintainers = with maintainers; [ marsam anhdle14 ];
```
Why did you remove @marsam? Usually I only remove maintainers with their consent or if the package has been unmaintained for YEARS.
