From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Tue, 24 Oct 2023 00:45:07 +0000
Message-ID: <157161.rc1369428031@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc1369007018@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc1369007018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1369428031
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -108,6 +108,12 @@ in
>        defaultText = literalMD "set by the test framework";
>      };
>  
> +    makeTestDriver = mkOption {
> +      description = mdDoc "Function that returns the package containing the test driver that will perform the testing instrumentation";
> +      type = types.functionTo types.package;

Agreed
