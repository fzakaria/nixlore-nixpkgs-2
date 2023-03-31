From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: 1.2.0 -> 1.3.1
Date: Fri, 31 Mar 2023 21:28:58 +0000
Message-ID: <223629.rc1154922711@nixpkgs.nixlore.dev>
In-Reply-To: <223629.rc1154897574@nixpkgs.nixlore.dev>
References: <223629@nixpkgs.nixlore.dev> <223629.rc1154897574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223629#discussion_r1154922711
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
> @@ -6,16 +6,20 @@
> [...]
> +    hash = "sha256-4iDuj+FM2EJKH/UspmCHqSypdTd3IXUdLQEsEI/SofY=";
>    };
>  
> -  vendorHash = "sha256-LxwP1eK88H/XsGsu8YA3ksZnYJcOr7OzqWmZDRHO5kU=";
> +  vendorHash = "sha256-MMEkgGyetwMEiD242CPYh619o4bo4zj87jnl7HvS0OE=";
> +
> +  subPackages = [
> +    "cmd/osv-scanner"

There is now other packages in the repository that are not meant to be built (and cannot in our case because it is not the same vendor) and published.  They are used internally as test cases for the new Govulncheck integration.
