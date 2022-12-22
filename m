From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:13:32 +0000
Message-ID: <207188.rc1055854773@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.b0d10bb3a2b6@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.b0d10bb3a2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854773
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantiphy/default.nix b/pkgs/development/python-modules/quantiphy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +  propagatedBuildInputs = [
> +    quantiphy-eval
> +    rkm-codes
> +  ];
> +
> +  meta = with lib; {
> +    description = "physical quantities (numbers with units)";

```suggestion
    description = "Module for physical quantities (numbers with units)";
```
