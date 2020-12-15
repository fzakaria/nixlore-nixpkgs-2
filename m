From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.27.0 -> 0.36.10
Date: Tue, 15 Dec 2020 00:51:12 +0000
Message-ID: <106779.rc542960644@nixpkgs.nixlore.dev>
In-Reply-To: <106779.rc542918198@nixpkgs.nixlore.dev>
References: <106779@nixpkgs.nixlore.dev> <106779.rc542918198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106779#discussion_r542960644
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

No, you're fine to add your name. Many packages in nixpkgs have multiple maintainers. Maintaining mostly is just a loose commitment to try to keep the package up to date, and be notified for testing purposes via GitHub when someone submits a PR for this package (e.g. ``marsam`` should've been notified for this package originally)

The syntax would be as I showed above.
